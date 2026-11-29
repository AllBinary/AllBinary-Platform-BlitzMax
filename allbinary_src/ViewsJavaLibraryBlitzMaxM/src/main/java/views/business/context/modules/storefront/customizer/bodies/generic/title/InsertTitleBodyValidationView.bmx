' Generated Code Do Not Modify
' package views.business.context.modules.storefront.customizer.bodies.generic.title
' juses TitleBodyCustomizerView ValidationComponentInterface LogUtil RequestParams HashMap TitleBodyValidation TransformInfoInterface Exception Document LogConfigTypes LogConfigTypeFactory JBoolean CustomizerUtil DomNodeInterface StringMaker Node StoreCustomizerComponentUtil

Type InsertTitleBodyValidationView Extends TitleBodyCustomizerView Implements ValidationComponentInterface
    ' logUtil is the field of TitleBodyCustomizerView

    ' Java field initializers and instance blocks run after the super constructor
    Method jfields_InsertTitleBodyValidationView()
        Self.logUtil_t = LogUtil_S.getInstance()
    End Method
    

    Method jinit_InsertTitleBodyValidationView:InsertTitleBodyValidationView(transformInfoInterface_l:TransformInfoInterface)
        Self.jinit_TitleBodyCustomizerView(transformInfoInterface_l)
        Self.jfields_InsertTitleBodyValidationView()
        Local requestHashMap:HashMap = New RequestParams.jinit_RequestParams(Self.getPageContext()).toHashMap()
        Self.titleBody = New TitleBodyValidation.jinit_TitleBodyValidation(requestHashMap)
        Return Self
    End Method
    

    Method toXmlDoc:Document()
        Return Null
    End Method
    

    Method isValid:JBoolean()
        Try
            If LogConfigTypes_S.jc().LOGGING.contains(LogConfigTypeFactory_S.getInstance().VIEW) Then
                Self.logUtil_t.putF("Started Validation", Self, Self.commonStrings_t.IS_VALID)
            End If
            Local isValid:JBoolean = Self.titleBody.isValid()
            If isValid = JBoolean_S.jc().TRUE_ Then
                CustomizerUtil_S.getInstance().insert(Self.getTransformInfoInterface(), DomNodeInterface(Self.titleBody))
            End If
            Return isValid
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
        Try
            Return StoreCustomizerComponentUtil_S.getInstance().generate(Self.abeClientInformation, Self.getTransformInfoInterface())
        Catch e:Exception
            If LogConfigTypes_S.jc().LOGGING.contains(LogConfigTypeFactory_S.getInstance().TAGHELPERERROR) Then
                Self.logUtil_t.put(Self.commonStrings_t.EXCEPTION, Self, "view()", e)
            End If
            Throw e
        End Try
        Return ""
    End Method
    

    Method getTransformInfoInterface:TransformInfoInterface()
        Return Super.getTransformInfoInterface()
    End Method
End Type

Type InsertTitleBodyValidationView_S
    Global jinst:InsertTitleBodyValidationView_S

    Function jc:InsertTitleBodyValidationView_S()
        If jinst = Null Then
            jinst = New InsertTitleBodyValidationView_S
            jinst.jclinit()
        End If
        Return jinst
    End Function

    Method jclinit()
    End Method
End Type


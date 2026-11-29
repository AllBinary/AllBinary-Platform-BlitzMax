' Generated Code Do Not Modify
' package views.business.context.modules.storefront.customizer.includes.style.css.template.retail
' juses CssCustomizerView ValidationComponentInterface LogUtil NameSpaceRequestParams HashMap CssStyleValidation TransformInfoInterface Exception Document JBoolean LogConfigTypes LogConfigTypeFactory CustomizerUtil DomNodeInterface StringMaker Node StoreCustomizerComponentUtil

Type InsertCssValidationView Extends CssCustomizerView Implements ValidationComponentInterface
    ' logUtil is the field of CssCustomizerView

    ' Java field initializers and instance blocks run after the super constructor
    Method jfields_InsertCssValidationView()
        Self.logUtil_t = LogUtil_S.getInstance()
    End Method
    

    Method jinit_InsertCssValidationView:InsertCssValidationView(transformInfoInterface_l:TransformInfoInterface)
        Self.jinit_CssCustomizerView(transformInfoInterface_l)
        Self.jfields_InsertCssValidationView()
        Local requestHashMap:HashMap = New NameSpaceRequestParams.jinit_NameSpaceRequestParams(Self.getPageContext()).toHashMap()
        Self.styleValidationInterface = New CssStyleValidation.jinit_CssStyleValidation(requestHashMap)
        Return Self
    End Method
    

    Method toXmlDoc:Document()
        Return Null
    End Method
    

    Method isValid:JBoolean()
        Try
            Local isValid:JBoolean = JBoolean_S.jc().TRUE_
            If LogConfigTypes_S.jc().LOGGING.contains(LogConfigTypeFactory_S.getInstance().VIEW) Then
                Self.logUtil_t.putF("Started Validation", Self, Self.commonStrings_t.IS_VALID)
            End If
            If isValid = JBoolean_S.jc().TRUE_ Then
                CustomizerUtil_S.getInstance().insert(Self.getTransformInfoInterface(), DomNodeInterface(Self.styleValidationInterface))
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

Type InsertCssValidationView_S
    Global jinst:InsertCssValidationView_S

    Function jc:InsertCssValidationView_S()
        If jinst = Null Then
            jinst = New InsertCssValidationView_S
            jinst.jclinit()
        End If
        Return jinst
    End Function

    Method jclinit()
    End Method
End Type


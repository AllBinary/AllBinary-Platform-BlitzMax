' Generated Code Do Not Modify
' package views.business.context.modules.storefront.customizer.bodies.generic
' juses GenericBodyCustomizerView ValidationComponentInterface LogUtil RequestParams HashMap GenericBodyValidation TransformInfoInterface Exception Document LogConfigTypes LogConfigTypeFactory JBoolean CustomizerUtil DomNodeInterface StringMaker Node StoreCustomizerComponentUtil

Type InsertGenericBodyValidationView Extends GenericBodyCustomizerView Implements ValidationComponentInterface
    ' logUtil is the field of GenericBodyCustomizerView

    ' Java field initializers and instance blocks run after the super constructor
    Method jfields_InsertGenericBodyValidationView()
        Self.logUtil_t = LogUtil_S.getInstance()
    End Method
    

    Method jinit_InsertGenericBodyValidationView:InsertGenericBodyValidationView(transformInfoInterface_l:TransformInfoInterface)
        Self.jinit_GenericBodyCustomizerView(transformInfoInterface_l)
        Self.jfields_InsertGenericBodyValidationView()
        Local requestHashMap:HashMap = New RequestParams.jinit_RequestParams(Self.getPageContext()).toHashMap()
        Self.body = New GenericBodyValidation.jinit_GenericBodyValidation(requestHashMap)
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
            Local isValid:JBoolean = Self.body.isValid()
            If isValid = JBoolean_S.jc().TRUE_ Then
                CustomizerUtil_S.getInstance().insert(Self.getTransformInfoInterface(), DomNodeInterface(Self.body))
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

Type InsertGenericBodyValidationView_S
    Global jinst:InsertGenericBodyValidationView_S

    Function jc:InsertGenericBodyValidationView_S()
        If jinst = Null Then
            jinst = New InsertGenericBodyValidationView_S
            jinst.jclinit()
        End If
        Return jinst
    End Function

    Method jclinit()
    End Method
End Type


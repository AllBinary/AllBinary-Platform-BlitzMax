' Generated Code Do Not Modify
' package views.business.context.modules.storefront.customizer.includes.style.theme
' juses ThemeCustomizerView ValidationComponentInterface LogUtil HashMap LogConfigTypes LogConfigTypeFactory NameSpaceRequestParams TransformInfoInterface Exception Document JBoolean ThemeValidation CustomizerUtil DomNodeInterface StringMaker Node StoreCustomizerComponentUtil

Type InsertThemeValidationView Extends ThemeCustomizerView Implements ValidationComponentInterface
    ' logUtil is the field of ThemeCustomizerView
    Field requestHashMap_InsertThemeValidationView:HashMap

    ' Java field initializers and instance blocks run after the super constructor
    Method jfields_InsertThemeValidationView()
        Self.logUtil_t = LogUtil_S.getInstance()
    End Method
    

    Method jinit_InsertThemeValidationView:InsertThemeValidationView(transformInfoInterface_l:TransformInfoInterface)
        Self.jinit_ThemeCustomizerView(transformInfoInterface_l)
        Self.jfields_InsertThemeValidationView()
        If LogConfigTypes_S.jc().LOGGING.contains(LogConfigTypeFactory_S.getInstance().VIEW) Then
            Self.logUtil_t.putF(Self.commonStrings_t.CONSTRUCTOR, Self, "started")
        End If
        Self.requestHashMap_InsertThemeValidationView = New NameSpaceRequestParams.jinit_NameSpaceRequestParams(Self.getPageContext()).toHashMap()
        If LogConfigTypes_S.jc().LOGGING.contains(LogConfigTypeFactory_S.getInstance().VIEW) Then
            Self.logUtil_t.putF(Self.commonStrings_t.CONSTRUCTOR, Self, "begin loading theme")
        End If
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
            Local themeValidation_l:ThemeValidation = New ThemeValidation.jinit_ThemeValidation(Self.getTransformInfoInterface(), Self.requestHashMap_InsertThemeValidationView)
            If themeValidation_l.isValid() = JBoolean_S.jc().FALSE_ Then
                isValid = JBoolean_S.jc().FALSE_
            End If
            Self.validationInterface_t = themeValidation_l.getCssStyleValidation()
            isValid = Self.validationInterface_t.isValid()
            If isValid = JBoolean_S.jc().TRUE_ Then
                CustomizerUtil_S.getInstance().insert(Self.getTransformInfoInterface(), DomNodeInterface(Self.validationInterface_t))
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

Type InsertThemeValidationView_S
    Global jinst:InsertThemeValidationView_S

    Function jc:InsertThemeValidationView_S()
        If jinst = Null Then
            jinst = New InsertThemeValidationView_S
            jinst.jclinit()
        End If
        Return jinst
    End Function

    Method jclinit()
    End Method
End Type


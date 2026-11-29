' Generated Code Do Not Modify
' package views.business.context.modules.storefront.customizer.includes.style.theme
' juses CssCustomizerView ValidationComponentInterface LogUtil CssStyleValidation TransformInfoInterface Exception Document CustomizerUtil DomNodeInterface JBoolean LogConfigTypes LogConfigTypeFactory StringMaker Node ValidationOnlyTempUtil

Type NewThemeValidationView Extends CssCustomizerView Implements ValidationComponentInterface
    ' logUtil is the field of CssCustomizerView

    ' Java field initializers and instance blocks run after the super constructor
    Method jfields_NewThemeValidationView()
        Self.logUtil_t = LogUtil_S.getInstance()
    End Method
    

    Method jinit_NewThemeValidationView:NewThemeValidationView(transformInfoInterface_l:TransformInfoInterface)
        Self.jinit_CssCustomizerView(transformInfoInterface_l)
        Self.jfields_NewThemeValidationView()
        Self.styleValidationInterface = New CssStyleValidation.jinit_CssStyleValidation()
        Return Self
    End Method
    

    Method toXmlDoc:Document()
        Return Null
    End Method
    

    Method isValid:JBoolean()
        Try
            CustomizerUtil_S.getInstance().insert(Self.getTransformInfoInterface(), DomNodeInterface(Self.styleValidationInterface))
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
            stringBuffer.append(Self.styleValidationInterface.validationInfo())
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

Type NewThemeValidationView_S
    Global jinst:NewThemeValidationView_S

    Function jc:NewThemeValidationView_S()
        If jinst = Null Then
            jinst = New NewThemeValidationView_S
            jinst.jclinit()
        End If
        Return jinst
    End Function

    Method jclinit()
    End Method
End Type


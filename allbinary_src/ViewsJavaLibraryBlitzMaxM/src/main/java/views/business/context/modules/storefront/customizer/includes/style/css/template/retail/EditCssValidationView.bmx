' Generated Code Do Not Modify
' package views.business.context.modules.storefront.customizer.includes.style.css.template.retail
' juses CssCustomizerView ValidationComponentInterface LogUtil TransformInfoInterface Exception CustomizerUtil Document EditCssStyleValidation JBoolean LogConfigTypes LogConfigTypeFactory StringMaker Node

Type EditCssValidationView Extends CssCustomizerView Implements ValidationComponentInterface
    ' logUtil is the field of CssCustomizerView

    ' Java field initializers and instance blocks run after the super constructor
    Method jfields_EditCssValidationView()
        Self.logUtil_t = LogUtil_S.getInstance()
    End Method
    

    Method jinit_EditCssValidationView:EditCssValidationView(transformInfoInterface_l:TransformInfoInterface)
        Self.jinit_CssCustomizerView(transformInfoInterface_l)
        Self.jfields_EditCssValidationView()
        Return Self
    End Method
    

    Method isValid:JBoolean()
        Try
            Local document_l:Document = CustomizerUtil_S.getInstance().getViewDataForComponentsInObjectConfig(Self.getTransformInfoInterface())
            Self.styleValidationInterface = New EditCssStyleValidation.jinit_EditCssStyleValidation(document_l)
            Local isValid:JBoolean = Self.styleValidationInterface.isValid()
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
    

    Method getTransformInfoInterface:TransformInfoInterface()
        Return Super.getTransformInfoInterface()
    End Method
End Type

Type EditCssValidationView_S
    Global jinst:EditCssValidationView_S

    Function jc:EditCssValidationView_S()
        If jinst = Null Then
            jinst = New EditCssValidationView_S
            jinst.jclinit()
        End If
        Return jinst
    End Function

    Method jclinit()
    End Method
End Type


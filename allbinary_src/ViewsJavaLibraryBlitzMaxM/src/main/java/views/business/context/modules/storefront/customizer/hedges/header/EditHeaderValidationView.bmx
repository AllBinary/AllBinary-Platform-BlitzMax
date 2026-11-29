' Generated Code Do Not Modify
' package views.business.context.modules.storefront.customizer.hedges.header
' juses TopBarView ValidationComponentInterface LogUtil TransformInfoInterface Exception HeadingValidation CustomizerUtil JBoolean LogConfigTypes LogConfigTypeFactory StringMaker Document Node

Type EditHeaderValidationView Extends TopBarView Implements ValidationComponentInterface
    ' logUtil is the field of TopBarView

    ' Java field initializers and instance blocks run after the super constructor
    Method jfields_EditHeaderValidationView()
        Self.logUtil_t = LogUtil_S.getInstance()
    End Method
    

    Method jinit_EditHeaderValidationView:EditHeaderValidationView(transformInfoInterface_l:TransformInfoInterface)
        Self.jinit_TopBarView(transformInfoInterface_l)
        Self.jfields_EditHeaderValidationView()
        Return Self
    End Method
    

    Method isValid:JBoolean()
        Try
            Self.heading = New HeadingValidation.jinit_HeadingValidation(CustomizerUtil_S.getInstance().getViewDataForComponentsInObjectConfig(Self.getTransformInfoInterface()))
            Local isValid:JBoolean = Self.heading.isValid()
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
            stringBuffer.append(Self.heading.validationInfo())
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

Type EditHeaderValidationView_S
    Global jinst:EditHeaderValidationView_S

    Function jc:EditHeaderValidationView_S()
        If jinst = Null Then
            jinst = New EditHeaderValidationView_S
            jinst.jclinit()
        End If
        Return jinst
    End Function

    Method jclinit()
    End Method
End Type


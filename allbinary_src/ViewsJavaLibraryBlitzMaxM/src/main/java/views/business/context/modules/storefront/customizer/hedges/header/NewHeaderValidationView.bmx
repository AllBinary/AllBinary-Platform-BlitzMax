' Generated Code Do Not Modify
' package views.business.context.modules.storefront.customizer.hedges.header
' juses TopBarView ValidationComponentInterface LogUtil HeadingValidation TransformInfoInterface Exception Document CustomizerUtil DomNodeInterface JBoolean LogConfigTypes LogConfigTypeFactory StringMaker Node

Type NewHeaderValidationView Extends TopBarView Implements ValidationComponentInterface
    ' logUtil is the field of TopBarView

    ' Java field initializers and instance blocks run after the super constructor
    Method jfields_NewHeaderValidationView()
        Self.logUtil_t = LogUtil_S.getInstance()
    End Method
    

    Method jinit_NewHeaderValidationView:NewHeaderValidationView(transformInfoInterface_l:TransformInfoInterface)
        Self.jinit_TopBarView(transformInfoInterface_l)
        Self.jfields_NewHeaderValidationView()
        Self.heading = New HeadingValidation.jinit_HeadingValidation()
        Return Self
    End Method
    

    Method toXmlDoc:Document()
        Return Null
    End Method
    

    Method isValid:JBoolean()
        Try
            CustomizerUtil_S.getInstance().insert(Self.getTransformInfoInterface(), DomNodeInterface(Self))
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

Type NewHeaderValidationView_S
    Global jinst:NewHeaderValidationView_S

    Function jc:NewHeaderValidationView_S()
        If jinst = Null Then
            jinst = New NewHeaderValidationView_S
            jinst.jclinit()
        End If
        Return jinst
    End Function

    Method jclinit()
    End Method
End Type


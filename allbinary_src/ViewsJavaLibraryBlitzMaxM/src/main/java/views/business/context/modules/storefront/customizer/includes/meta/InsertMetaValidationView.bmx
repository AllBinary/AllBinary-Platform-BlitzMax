' Generated Code Do Not Modify
' package views.business.context.modules.storefront.customizer.includes.meta
' juses MetaView ValidationComponentInterface LogUtil TransformInfoInterface Exception Document JBoolean CustomizerUtil DomNodeInterface LogConfigTypes LogConfigTypeFactory StringMaker Node

Type InsertMetaValidationView Extends MetaView Implements ValidationComponentInterface
    ' logUtil is the field of MetaView

    ' Java field initializers and instance blocks run after the super constructor
    Method jfields_InsertMetaValidationView()
        Self.logUtil_t = LogUtil_S.getInstance()
    End Method
    

    Method jinit_InsertMetaValidationView:InsertMetaValidationView(transformInfoInterface_l:TransformInfoInterface)
        Self.jinit_MetaView(transformInfoInterface_l)
        Self.jfields_InsertMetaValidationView()
        Return Self
    End Method
    

    Method toXmlDoc:Document()
        Return Null
    End Method
    

    Method isValid:JBoolean()
        Try
            Local isValid:JBoolean = JBoolean_S.jc().TRUE_
            CustomizerUtil_S.getInstance().insert(Self.getTransformInfoInterface(), DomNodeInterface(Self))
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
    

    Method getTransformInfoInterface:TransformInfoInterface()
        Return Super.getTransformInfoInterface()
    End Method
End Type

Type InsertMetaValidationView_S
    Global jinst:InsertMetaValidationView_S

    Function jc:InsertMetaValidationView_S()
        If jinst = Null Then
            jinst = New InsertMetaValidationView_S
            jinst.jclinit()
        End If
        Return jinst
    End Function

    Method jclinit()
    End Method
End Type


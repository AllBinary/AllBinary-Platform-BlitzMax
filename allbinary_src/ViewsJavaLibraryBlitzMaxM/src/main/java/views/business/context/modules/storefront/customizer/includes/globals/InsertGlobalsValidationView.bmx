' Generated Code Do Not Modify
' package views.business.context.modules.storefront.customizer.includes.globals
' juses GlobalsView ValidationComponentInterface LogUtil TransformInfoInterface Exception Document JBoolean CustomizerUtil DomNodeInterface LogConfigTypes LogConfigTypeFactory StringMaker Node

Type InsertGlobalsValidationView Extends GlobalsView Implements ValidationComponentInterface
    ' logUtil is the field of GlobalsView

    ' Java field initializers and instance blocks run after the super constructor
    Method jfields_InsertGlobalsValidationView()
        Self.logUtil_t = LogUtil_S.getInstance()
    End Method
    

    Method jinit_InsertGlobalsValidationView:InsertGlobalsValidationView(transformInfoInterface_l:TransformInfoInterface)
        Self.jinit_GlobalsView(transformInfoInterface_l)
        Self.jfields_InsertGlobalsValidationView()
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

Type InsertGlobalsValidationView_S
    Global jinst:InsertGlobalsValidationView_S

    Function jc:InsertGlobalsValidationView_S()
        If jinst = Null Then
            jinst = New InsertGlobalsValidationView_S
            jinst.jclinit()
        End If
        Return jinst
    End Function

    Method jclinit()
    End Method
End Type


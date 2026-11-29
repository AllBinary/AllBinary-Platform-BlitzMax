' Generated Code Do Not Modify
' package views.admin.payment.gateways
' juses HttpStoreComponentView ValidationComponentInterface TransformInfoInterface Exception JBoolean Document Node SelectExistingView

Type SelectExistingValidationView Extends HttpStoreComponentView Implements ValidationComponentInterface
    

    Method jinit_SelectExistingValidationView:SelectExistingValidationView(transformInfoInterface_l:TransformInfoInterface)
        Self.jinit_HttpStoreComponentView(transformInfoInterface_l)
        Return Self
    End Method
    

    Method isValid:JBoolean()
        Return JBoolean_S.jc().TRUE_
    End Method
    

    Method toValidationInfoDoc:Document()
        Return Null
    End Method
    

    Method toValidationInfoNode:Node(document_l:Document)
        Return Null
    End Method
    

    Method validationInfo:String()
        Throw New Exception.jinit_Exception("validationInfo")
    End Method
    

    Method toXmlDoc:Document()
        Return Null
    End Method
    

    Method toXmlNode:Node(document_l:Document)
        Return Null
    End Method
    

    Method view:String()
        Return New SelectExistingView.jinit_SelectExistingView(Self.getTransformInfoInterface()).view()
    End Method
    

    Method getTransformInfoInterface:TransformInfoInterface()
        Return Super.getTransformInfoInterface()
    End Method
End Type

Type SelectExistingValidationView_S
    Global jinst:SelectExistingValidationView_S

    Function jc:SelectExistingValidationView_S()
        If jinst = Null Then
            jinst = New SelectExistingValidationView_S
            jinst.jclinit()
        End If
        Return jinst
    End Function

    Method jclinit()
    End Method
End Type


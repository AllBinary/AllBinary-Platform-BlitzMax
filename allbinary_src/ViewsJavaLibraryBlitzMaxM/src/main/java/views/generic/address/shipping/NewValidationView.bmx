' Generated Code Do Not Modify
' package views.generic.address.shipping
' juses ShippingAddressView ValidationComponentInterface TransformInfoInterface Exception StreetAddress JBoolean Document Node

Type NewValidationView Extends ShippingAddressView Implements ValidationComponentInterface
    

    Method jinit_NewValidationView:NewValidationView(transformInfoInterface_l:TransformInfoInterface)
        Self.jinit_ShippingAddressView(transformInfoInterface_l)
        Return Self
    End Method
    

    Method isValid:JBoolean()
        Self.streetAddress_t = New StreetAddress.jinit_StreetAddress()
        Return JBoolean_S.jc().TRUE_
    End Method
    

    Method validationInfo:String()
        Return "Please contact the administrator."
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

Type NewValidationView_S
    Global jinst:NewValidationView_S

    Function jc:NewValidationView_S()
        If jinst = Null Then
            jinst = New NewValidationView_S
            jinst.jclinit()
        End If
        Return jinst
    End Function

    Method jclinit()
    End Method
End Type


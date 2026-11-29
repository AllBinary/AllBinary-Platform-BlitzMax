' Generated Code Do Not Modify
' package views.generic.address.shipping
' juses ShippingAddressView ValidationComponentInterface TransformInfoInterface Exception StreetAddress JBoolean Document Node

Type AddValidationView Extends ShippingAddressView Implements ValidationComponentInterface
    

    Method jinit_AddValidationView:AddValidationView(transformInfoInterface_l:TransformInfoInterface)
        Self.jinit_ShippingAddressView(transformInfoInterface_l)
        Return Self
    End Method
    

    Method isValid:JBoolean()
        Self.streetAddress_t = New StreetAddress.jinit_StreetAddress(Self.getRequest())
        If Self.streetAddress_t.isValid() = JBoolean_S.jc().FALSE_ Then
            Return JBoolean_S.jc().FALSE_
        End If
        Return JBoolean_S.jc().TRUE_
    End Method
    

    Method validationInfo:String()
        Return Self.streetAddress_t.validationInfo()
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

Type AddValidationView_S
    Global jinst:AddValidationView_S

    Function jc:AddValidationView_S()
        If jinst = Null Then
            jinst = New AddValidationView_S
            jinst.jclinit()
        End If
        Return jinst
    End Function

    Method jclinit()
    End Method
End Type


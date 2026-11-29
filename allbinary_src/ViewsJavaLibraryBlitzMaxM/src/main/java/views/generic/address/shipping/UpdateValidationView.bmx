' Generated Code Do Not Modify
' package views.generic.address.shipping
' juses ShippingAddressView ValidationComponentInterface TransformInfoInterface Exception StreetAddress JBoolean Document Node

Type UpdateValidationView Extends ShippingAddressView Implements ValidationComponentInterface
    

    Method jinit_UpdateValidationView:UpdateValidationView(transformInfoInterface_l:TransformInfoInterface)
        Self.jinit_ShippingAddressView(transformInfoInterface_l)
        Return Self
    End Method
    

    Method isValid:JBoolean()
        Self.streetAddress_t = New StreetAddress.jinit_StreetAddress(Self.getRequest())
        If Self.streetAddress_t.isValid() = JBoolean_S.jc().FALSE_ Then
            Return JBoolean_S.jc().FALSE_
        End If
        Return Self.streetAddress_t.isValid()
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

Type UpdateValidationView_S
    Global jinst:UpdateValidationView_S

    Function jc:UpdateValidationView_S()
        If jinst = Null Then
            jinst = New UpdateValidationView_S
            jinst.jclinit()
        End If
        Return jinst
    End Function

    Method jclinit()
    End Method
End Type


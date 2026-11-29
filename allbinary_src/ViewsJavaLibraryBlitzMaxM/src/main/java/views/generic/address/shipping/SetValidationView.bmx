' Generated Code Do Not Modify
' package views.generic.address.shipping
' juses ShippingAddressView ValidationComponentInterface TransformInfoInterface Exception JBoolean MESSAGES Document Node

Type SetValidationView Extends ShippingAddressView Implements ValidationComponentInterface
    

    Method jinit_SetValidationView:SetValidationView(transformInfoInterface_l:TransformInfoInterface)
        Self.jinit_ShippingAddressView(transformInfoInterface_l)
        Return Self
    End Method
    

    Method isValid:JBoolean()
        Return JBoolean_S.jc().TRUE_
    End Method
    

    Method validationInfo:String()
        Return MESSAGES_S.jc().CONTACTADMIN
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

Type SetValidationView_S
    Global jinst:SetValidationView_S

    Function jc:SetValidationView_S()
        If jinst = Null Then
            jinst = New SetValidationView_S
            jinst.jclinit()
        End If
        Return jinst
    End Function

    Method jclinit()
    End Method
End Type


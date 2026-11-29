' Generated Code Do Not Modify
' package views.generic.address.shipping
' juses ShippingAddressView ValidationComponentInterface TransformInfoHttpInterface StreetAddressData TransformInfoInterface Exception JBoolean ShippingAddressesEntity JInteger Document Node

Type EditValidationView Extends ShippingAddressView Implements ValidationComponentInterface
    Field value_EditValidationView:String
    

    Method jinit_EditValidationView:EditValidationView(transformInfoInterface_l:TransformInfoInterface)
        Self.jinit_ShippingAddressView(transformInfoInterface_l)
        Local httpTransformInfoInterface:TransformInfoHttpInterface = TransformInfoHttpInterface(Self.getTransformInfoInterface())
        Self.value_EditValidationView = httpTransformInfoInterface.getPageContext().getRequest().getParameter(StreetAddressData_S.jc().ID)
        Return Self
    End Method
    

    Method isValid:JBoolean()
        If Self.getWeblisketSession().getUserName() <> Null Then
            Return JBoolean_S.jc().FALSE_
        End If
        Local billingAddressesEntity:ShippingAddressesEntity = New ShippingAddressesEntity.jinit_ShippingAddressesEntity(Self.getWeblisketSession().getUserName())
        Self.streetAddress_t = billingAddressesEntity.get(New JInteger.jinit_JInteger(Self.value_EditValidationView))
        If Self.streetAddress_t = Null Then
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

Type EditValidationView_S
    Global jinst:EditValidationView_S

    Function jc:EditValidationView_S()
        If jinst = Null Then
            jinst = New EditValidationView_S
            jinst.jclinit()
        End If
        Return jinst
    End Function

    Method jclinit()
    End Method
End Type


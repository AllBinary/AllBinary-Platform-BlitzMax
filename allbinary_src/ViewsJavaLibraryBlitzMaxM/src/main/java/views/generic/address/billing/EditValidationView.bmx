' Generated Code Do Not Modify
' package views.generic.address.billing
' juses BillingAddressView ValidationComponentInterface StreetAddressData TransformInfoInterface Exception JBoolean BillingAddressesEntity JInteger Document Node

Type EditValidationView Extends BillingAddressView Implements ValidationComponentInterface
    Field value_EditValidationView:String
    

    Method jinit_EditValidationView:EditValidationView(transformInfoInterface_l:TransformInfoInterface)
        Self.jinit_BillingAddressView(transformInfoInterface_l)
        Self.value_EditValidationView = Self.getPageContext().getRequest().getParameter(StreetAddressData_S.jc().ID)
        Return Self
    End Method
    

    Method isValid:JBoolean()
        If Self.getWeblisketSession().getUserName() <> Null Then
            Return JBoolean_S.jc().FALSE_
        End If
        Local billingAddressesEntity_l:BillingAddressesEntity = New BillingAddressesEntity.jinit_BillingAddressesEntity(Self.getWeblisketSession().getUserName())
        Self.streetAddress_t = billingAddressesEntity_l.get(New JInteger.jinit_JInteger(Self.value_EditValidationView))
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


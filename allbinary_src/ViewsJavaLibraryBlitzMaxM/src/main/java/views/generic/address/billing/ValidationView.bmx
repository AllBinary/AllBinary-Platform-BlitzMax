' Generated Code Do Not Modify
' package views.generic.address.billing
' juses BillingAddressesView ValidationComponentInterface TransformInfoInterface Exception BillingAddressesEntity JBoolean Document Node

Type ValidationView Extends BillingAddressesView Implements ValidationComponentInterface
    

    Method jinit_ValidationView:ValidationView(transformInfoInterface_l:TransformInfoInterface)
        Self.jinit_BillingAddressesView(transformInfoInterface_l)
        Return Self
    End Method
    

    Method isValid:JBoolean()
        Local billingAddressesEntity_l:BillingAddressesEntity = New BillingAddressesEntity.jinit_BillingAddressesEntity(Self.getWeblisketSession().getUserName())
        Self.streetAddresses = billingAddressesEntity_l.get()
        If Self.streetAddresses = Null Then
            Return JBoolean_S.jc().FALSE_
        End If
        If Self.streetAddresses.size() < 1 Then
            Return JBoolean_S.jc().FALSE_
        End If
        Return JBoolean_S.jc().TRUE_
    End Method
    

    Method validationInfo:String()
        Return "No Billing Addresses to display.<br />"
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

Type ValidationView_S
    Global jinst:ValidationView_S

    Function jc:ValidationView_S()
        If jinst = Null Then
            jinst = New ValidationView_S
            jinst.jclinit()
        End If
        Return jinst
    End Function

    Method jclinit()
    End Method
End Type


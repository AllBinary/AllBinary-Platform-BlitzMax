' Generated Code Do Not Modify
' package views.generic.address.shipping
' juses ShippingAddressesView ValidationComponentInterface TransformInfoInterface Exception ShippingAddressesEntity JBoolean StreetAddress Document Node

Type ValidationView Extends ShippingAddressesView Implements ValidationComponentInterface
    

    Method jinit_ValidationView:ValidationView(transformInfoInterface_l:TransformInfoInterface)
        Self.jinit_ShippingAddressesView(transformInfoInterface_l)
        Return Self
    End Method
    

    Method isValid:JBoolean()
        Local billingAddressesEntity:ShippingAddressesEntity = New ShippingAddressesEntity.jinit_ShippingAddressesEntity(Self.getWeblisketSession().getUserName())
        Self.streetAddressList = billingAddressesEntity.get()
        If Self.streetAddressList = Null Then
            Return JBoolean_S.jc().FALSE_
        End If
        Local size:Int = Self.streetAddressList.size()
        If 1 Then
            Local index:Int = 0
            #jl1
            While index < size
            Local streetAddress_l:StreetAddress = StreetAddress(Self.streetAddressList.get(index))
            If streetAddress_l.isValid() = JBoolean_S.jc().FALSE_ Then
                Self.streetAddressList.remove(streetAddress_l)
            End If
                index :+ 1
            Wend
        End If
        If Self.streetAddressList.size() < 1 Then
            Return JBoolean_S.jc().FALSE_
        End If
        Return JBoolean_S.jc().TRUE_
    End Method
    

    Method validationInfo:String()
        Return "No Shipping Addresses to display.<br />"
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


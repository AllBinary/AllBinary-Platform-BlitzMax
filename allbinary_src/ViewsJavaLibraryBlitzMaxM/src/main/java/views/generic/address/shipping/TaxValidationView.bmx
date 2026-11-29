' Generated Code Do Not Modify
' package views.generic.address.shipping
' juses ShippingAddressView ValidationComponentInterface TransformInfoInterface Exception ShippingAddressesEntity BasicArrayList JBoolean StreetAddress ShippingAddressData StringUtil Document Node

Type TaxValidationView Extends ShippingAddressView Implements ValidationComponentInterface
    

    Method jinit_TaxValidationView:TaxValidationView(transformInfoInterface_l:TransformInfoInterface)
        Self.jinit_ShippingAddressView(transformInfoInterface_l)
        Return Self
    End Method
    

    Method isValid:JBoolean()
        Local billingAddressesEntity:ShippingAddressesEntity = New ShippingAddressesEntity.jinit_ShippingAddressesEntity(Self.getWeblisketSession().getUserName())
        Local streetAddressList:BasicArrayList = billingAddressesEntity.get()
        If streetAddressList = Null Then
            Return JBoolean_S.jc().FALSE_
        End If
        Local size:Int = streetAddressList.size()
        If 1 Then
            Local index:Int = 0
            #jl1
            While index < size
            Local aStreetAddress:StreetAddress = StreetAddress(streetAddressList.get(index))
            If (aStreetAddress.getName()).Compare(ShippingAddressData_S.jc().TAX) = 0 Then
                Self.streetAddress_t = aStreetAddress
                Return JBoolean_S.jc().TRUE_
            End If
                index :+ 1
            Wend
        End If
        Return JBoolean_S.jc().FALSE_
    End Method
    

    Method validationInfo:String()
        Return StringUtil_S.getInstance().EMPTY_STRING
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

Type TaxValidationView_S
    Global jinst:TaxValidationView_S

    Function jc:TaxValidationView_S()
        If jinst = Null Then
            jinst = New TaxValidationView_S
            jinst.jclinit()
        End If
        Return jinst
    End Function

    Method jclinit()
    End Method
End Type


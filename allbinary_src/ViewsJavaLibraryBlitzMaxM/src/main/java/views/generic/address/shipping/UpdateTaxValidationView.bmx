' Generated Code Do Not Modify
' package views.generic.address.shipping
' juses ShippingAddressView ValidationComponentInterface TransformInfoInterface Exception StreetAddress StoreFrontFactory StoreFrontInterface TaxFactory JBoolean ShippingAddressesEntity BasicArrayList ShippingAddressData Document Node

Type UpdateTaxValidationView Extends ShippingAddressView Implements ValidationComponentInterface
    

    Method jinit_UpdateTaxValidationView:UpdateTaxValidationView(transformInfoInterface_l:TransformInfoInterface)
        Self.jinit_ShippingAddressView(transformInfoInterface_l)
        Return Self
    End Method
    

    Method isValid:JBoolean()
        Self.streetAddress_t = New StreetAddress.jinit_StreetAddress(Self.getRequest())
        Local storeFrontInterface_l:StoreFrontInterface = StoreFrontFactory_S.getInstance(Self.getTransformInfoInterface().getStoreName())
        If TaxFactory_S.getInstance().getInstance(Self.abeClientInformation, storeFrontInterface_l).isValid(Self.streetAddress_t, storeFrontInterface_l) = JBoolean_S.jc().FALSE_ Then
            Return JBoolean_S.jc().FALSE_
        End If
        Local billingAddressesEntity:ShippingAddressesEntity = New ShippingAddressesEntity.jinit_ShippingAddressesEntity(Self.getWeblisketSession().getUserName())
        Local streetAddressList:BasicArrayList = billingAddressesEntity.get()
        If streetAddressList = Null Then
            Return JBoolean_S.jc().FALSE_
        End If
        Local count:Int = 0
        Local size:Int = streetAddressList.size()
        If 1 Then
            Local index:Int = 0
            #jl1
            While index < size
            Local aStreetAddress:StreetAddress = StreetAddress(streetAddressList.get(index))
            If (aStreetAddress.getName()).Compare(ShippingAddressData_S.jc().TAX) = 0 Then
                count :+ 1
            End If
                index :+ 1
            Wend
        End If
        If count <> 1 Then
            Return JBoolean_S.jc().FALSE_
        End If
        Return JBoolean_S.jc().TRUE_
    End Method
    

    Method validationInfo:String()
        Return "Unable to update tax location."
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

Type UpdateTaxValidationView_S
    Global jinst:UpdateTaxValidationView_S

    Function jc:UpdateTaxValidationView_S()
        If jinst = Null Then
            jinst = New UpdateTaxValidationView_S
            jinst.jclinit()
        End If
        Return jinst
    End Function

    Method jclinit()
    End Method
End Type


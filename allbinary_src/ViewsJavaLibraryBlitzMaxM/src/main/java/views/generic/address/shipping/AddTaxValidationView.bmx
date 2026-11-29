' Generated Code Do Not Modify
' package views.generic.address.shipping
' juses ShippingAddressView ValidationComponentInterface LogUtil TransformInfoInterface Exception StreetAddress StoreFrontFactory StoreFrontInterface TaxFactory TaxModuleInterface JBoolean ShippingAddressesEntity BasicArrayList ShippingAddressData LogConfigTypes LogConfigTypeFactory StringMaker Document Node

Type AddTaxValidationView Extends ShippingAddressView Implements ValidationComponentInterface
    ' logUtil is the field of ShippingAddressView

    ' Java field initializers and instance blocks run after the super constructor
    Method jfields_AddTaxValidationView()
        Self.logUtil_t = LogUtil_S.getInstance()
    End Method
    

    Method jinit_AddTaxValidationView:AddTaxValidationView(transformInfoInterface_l:TransformInfoInterface)
        Self.jinit_ShippingAddressView(transformInfoInterface_l)
        Self.jfields_AddTaxValidationView()
        Return Self
    End Method
    

    Method isValid:JBoolean()
        Try
            Self.streetAddress_t = New StreetAddress.jinit_StreetAddress(Self.getRequest())
            Local storeFrontInterface_l:StoreFrontInterface = StoreFrontFactory_S.getInstance(Self.getTransformInfoInterface().getStoreName())
            Local taxInterface:TaxModuleInterface = TaxFactory_S.getInstance().getInstance(Self.abeClientInformation, storeFrontInterface_l)
            If taxInterface = Null Then
                Return JBoolean_S.jc().FALSE_
            End If
            If taxInterface.isValid(Self.streetAddress_t, storeFrontInterface_l) = JBoolean_S.jc().FALSE_ Then
                Return JBoolean_S.jc().FALSE_
            End If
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
                    Return JBoolean_S.jc().FALSE_
                End If
                    index :+ 1
                Wend
            End If
            Return JBoolean_S.jc().TRUE_
        Catch e:Exception
            If LogConfigTypes_S.jc().LOGGING.contains(LogConfigTypeFactory_S.getInstance().VIEWERROR) Then
                Self.logUtil_t.put("Failed to validate", Self, Self.commonStrings_t.IS_VALID, e)
            End If
            Return JBoolean_S.jc().FALSE_
        End Try
        Return Null
    End Method
    

    Method validationInfo:String()
        Try
            Local stringBuffer:StringMaker = New StringMaker.jinit_StringMaker()
            Local storeFrontInterface_l:StoreFrontInterface = StoreFrontFactory_S.getInstance(Self.getTransformInfoInterface().getStoreName())
            Local taxInterface:TaxModuleInterface = TaxFactory_S.getInstance().getInstance(Self.abeClientInformation, storeFrontInterface_l)
            If taxInterface = Null Then
                stringBuffer.append("Unable to Load Tax Component<br/>")
            Else
                If taxInterface.isValid(Self.streetAddress_t, storeFrontInterface_l) = JBoolean_S.jc().FALSE_ Then
                    stringBuffer.append("Unable to validate address with Tax Component<br/>")
                End If
            End If
            Local billingAddressesEntity:ShippingAddressesEntity = New ShippingAddressesEntity.jinit_ShippingAddressesEntity(Self.getWeblisketSession().getUserName())
            Local streetAddressList:BasicArrayList = billingAddressesEntity.get()
            Local size:Int = streetAddressList.size()
            If 1 Then
                Local index:Int = 0
                #jl2
                While index < size
                Local aStreetAddress:StreetAddress = StreetAddress(streetAddressList.get(index))
                If (aStreetAddress.getName()).Compare(ShippingAddressData_S.jc().TAX) = 0 Then
                    stringBuffer.append("Not a valid tax location<br/>")
                End If
                    index :+ 1
                Wend
            End If
            Return stringBuffer.toString()
        Catch e:Exception
            If LogConfigTypes_S.jc().LOGGING.contains(LogConfigTypeFactory_S.getInstance().VIEWERROR) Then
                Self.logUtil_t.put("Failed to create validateInfo", Self, "validationInfo()", e)
            End If
            Return "Error Creating ValidationInfo"
        End Try
        Return ""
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

Type AddTaxValidationView_S
    Global jinst:AddTaxValidationView_S

    Function jc:AddTaxValidationView_S()
        If jinst = Null Then
            jinst = New AddTaxValidationView_S
            jinst.jclinit()
        End If
        Return jinst
    End Function

    Method jclinit()
    End Method
End Type


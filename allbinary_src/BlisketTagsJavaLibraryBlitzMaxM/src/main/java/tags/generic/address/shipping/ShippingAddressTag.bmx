' Generated Code Do Not Modify
' package tags.generic.address.shipping
' juses StoreValidationTransformTag GLOBALS2 ShippingAddressData Exception AbResponseHandler LicensingException JspTagException

Type ShippingAddressTag Extends StoreValidationTransformTag
    Field value_ShippingAddressTag:String
    

    Method jinit_ShippingAddressTag:ShippingAddressTag()
        Self.jinit_StoreValidationTransformTag()
        Return Self
    End Method
    

    Method doStartTag:Int()
        Try
            If Self.getCommand() <> Null Then
                If Self.getCommand().compareTo(GLOBALS2_S.jc().VIEW) = 0 Then
                    Self.setName("Basic Shipping Address View")
                    Self.setObjectFile("views.generic.address.shipping.ViewShippingAddressesView")
                ElseIf Self.getCommand().compareTo(GLOBALS2_S.jc().EDIT) = 0 Then
                    Self.setName("Basic Shipping Address View")
                    Self.setObjectFile("views.generic.address.shipping.EditShippingAddressesView")
                ElseIf Self.getCommand().compareTo(GLOBALS2_S.jc().NEW_) = 0 Then
                    Self.setName("Basic Shipping Address View")
                    Self.setObjectFile("views.generic.address.shipping.NewShippingAddressesView")
                ElseIf Self.getCommand().compareTo(Self.commonStrings_t.INSERT) = 0 Then
                    Self.setName("Basic Shipping Address View")
                    Self.setObjectFile("views.generic.address.shipping.AddShippingAddressesView")
                ElseIf Self.getCommand().compareTo(Self.commonStrings_t.DELETE__u6) = 0 Then
                    Self.setName("Basic Shipping Address View")
                    Self.setObjectFile("views.generic.address.shipping.DeleteShippingAddressesView")
                ElseIf Self.getCommand().compareTo(ShippingAddressData_S.jc().SELECT_) = 0 Then
                    Self.setName("Basic Shipping Address View")
                    Self.setObjectFile("views.generic.address.shipping.SelectShippingAddressesView")
                ElseIf Self.getCommand().compareTo(ShippingAddressData_S.jc().SETTOBILLINGADDRESS) = 0 Then
                    Self.setName("Basic Shipping Address View")
                    Self.setObjectFile("views.generic.address.shipping.SetShippingAddressesView")
                Else
                    Throw New Exception.jinit_Exception("No Such View Command: " + JR.str(Self.getCommand()))
                End If
                Return Super.doStartTag()
            End If
            Throw New Exception.jinit_Exception("Command Null")
        Catch e:LicensingException
            AbResponseHandler_S.sendJspTagLicensingRedirect(Self.pageContext, e)
            Return StoreValidationTransformTag_S.jc().SKIP_BODY
        Catch e:Exception
            AbResponseHandler_S.sendJspTagRedirect(Self.pageContext, e)
            Return StoreValidationTransformTag_S.jc().SKIP_BODY
        End Try
        Return 0
    End Method
End Type

Type ShippingAddressTag_S
    Global jinst:ShippingAddressTag_S

    Function jc:ShippingAddressTag_S()
        If jinst = Null Then
            jinst = New ShippingAddressTag_S
            jinst.jclinit()
        End If
        Return jinst
    End Function

    Method jclinit()
    End Method
End Type


' Generated Code Do Not Modify
' package tags.generic.address.billing
' juses StoreValidationTransformTag GLOBALS2 BillingAddressData Exception AbResponseHandler LicensingException JspTagException

Type BillingAddressTag Extends StoreValidationTransformTag
    

    Method jinit_BillingAddressTag:BillingAddressTag()
        Self.jinit_StoreValidationTransformTag()
        Return Self
    End Method
    

    Method doStartTag:Int()
        Try
            If Self.getCommand() <> Null Then
                If Self.getCommand().compareTo(GLOBALS2_S.jc().VIEW) = 0 Then
                    Self.setName("Basic Billing Address View")
                    Self.setObjectFile("views.generic.address.billing.ValidationView")
                ElseIf Self.getCommand().compareTo(GLOBALS2_S.jc().EDIT) = 0 Then
                    Self.setName("Basic Billing Address View")
                    Self.setObjectFile("views.generic.address.billing.EditValidationView")
                ElseIf Self.getCommand().compareTo(GLOBALS2_S.jc().NEW_) = 0 Then
                    Self.setName("Basic Billing Address View")
                    Self.setObjectFile("views.generic.address.billing.NewValidationView")
                ElseIf Self.getCommand().compareTo(Self.commonStrings_t.INSERT) = 0 Then
                    Self.setName("Basic Billing Address View")
                    Self.setObjectFile("views.generic.address.billing.AddValidationView")
                ElseIf Self.getCommand().compareTo(Self.commonStrings_t.DELETE__u6) = 0 Then
                    Self.setName("Basic Billing Address View")
                    Self.setObjectFile("views.generic.address.billing.DeleteValidationView")
                ElseIf Self.getCommand().compareTo(BillingAddressData_S.jc().SELECT_) = 0 Then
                    Self.setName("Basic Billing Address View")
                    Self.setObjectFile("views.generic.address.billing.SelectValidationView")
                ElseIf Self.getCommand().compareTo(BillingAddressData_S.jc().SETTOSHIPPINGADDRESS) = 0 Then
                    Self.setName("Basic Billing Address View")
                    Self.setObjectFile("views.generic.address.billing.SetValidationView")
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

Type BillingAddressTag_S
    Global jinst:BillingAddressTag_S

    Function jc:BillingAddressTag_S()
        If jinst = Null Then
            jinst = New BillingAddressTag_S
            jinst.jclinit()
        End If
        Return jinst
    End Function

    Method jclinit()
    End Method
End Type


' Generated Code Do Not Modify
' package tags.generic.address.shipping
' juses StoreValidationTransformTag GLOBALS2 Exception AbResponseHandler LicensingException JspTagException

Type TaxAddressTag Extends StoreValidationTransformTag
    

    Method jinit_TaxAddressTag:TaxAddressTag()
        Self.jinit_StoreValidationTransformTag()
        Return Self
    End Method
    

    Method doStartTag:Int()
        Try
            If Self.getCommand() <> Null Then
                If Self.getCommand().compareTo(GLOBALS2_S.jc().VIEW) = 0 Then
                    Self.setName("Basic Shipping Address View")
                    Self.setObjectFile("views.generic.address.shipping.TaxValidationView")
                ElseIf Self.getCommand().compareTo(GLOBALS2_S.jc().NEW_) = 0 Then
                    Self.setName("Basic Shipping Address View")
                    Self.setObjectFile("views.generic.address.shipping.NewValidationView")
                ElseIf Self.getCommand().compareTo(Self.commonStrings_t.INSERT) = 0 Then
                    Self.setName("Basic Shipping Address View")
                    Self.setObjectFile("views.generic.address.shipping.AddTaxValidationView")
                ElseIf Self.getCommand().compareTo(Self.commonStrings_t.UPDATE) = 0 Then
                    Self.setName("Basic Shipping Address View")
                    Self.setObjectFile("views.generic.address.shipping.UpdateTaxValidationView")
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

Type TaxAddressTag_S
    Global jinst:TaxAddressTag_S

    Function jc:TaxAddressTag_S()
        If jinst = Null Then
            jinst = New TaxAddressTag_S
            jinst.jclinit()
        End If
        Return jinst
    End Function

    Method jclinit()
    End Method
End Type


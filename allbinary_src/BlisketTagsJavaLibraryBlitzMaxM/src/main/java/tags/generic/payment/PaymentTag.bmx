' Generated Code Do Not Modify
' package tags.generic.payment
' juses StoreValidationTransformTag PaymentData Exception AbResponseHandler LicensingException JspTagException

Type PaymentTag Extends StoreValidationTransformTag
    

    Method jinit_PaymentTag:PaymentTag()
        Self.jinit_StoreValidationTransformTag()
        Return Self
    End Method
    

    Method doStartTag:Int()
        Try
            Self.setName("Basic Payment View")
            Self.setObjectFile("views.generic.payment.ValidationView")
            If Self.getCommand() <> Null Then
                If ((Self.getCommand().compareTo(PaymentData_S.jc().VIEW) = 0) Or (Self.getCommand().compareTo(PaymentData_S.jc().CHANGE) = 0)) Or (Self.getCommand().compareTo(PaymentData_S.jc().ADDNEW) = 0) Then
                ElseIf Self.getCommand().compareTo(Self.commonStrings_t.INSERT) = 0 Then
                ElseIf Self.getCommand().compareTo(Self.commonStrings_t.DELETE__u6) = 0 Then
                    Return Self.EVAL_BODY_INCLUDE
                ElseIf Self.getCommand().compareTo(PaymentData_S.jc().SELECT_) = 0 Then
                    Return Self.EVAL_BODY_INCLUDE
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

Type PaymentTag_S
    Global jinst:PaymentTag_S

    Function jc:PaymentTag_S()
        If jinst = Null Then
            jinst = New PaymentTag_S
            jinst.jclinit()
        End If
        Return jinst
    End Function

    Method jclinit()
    End Method
End Type


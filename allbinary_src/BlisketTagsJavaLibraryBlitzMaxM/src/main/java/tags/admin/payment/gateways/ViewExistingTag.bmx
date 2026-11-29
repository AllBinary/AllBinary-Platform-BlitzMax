' Generated Code Do Not Modify
' package tags.admin.payment.gateways
' juses StoreValidationTransformTag GLOBALS2 Exception AbResponseHandler JspTagException

Type ViewExistingTag Extends StoreValidationTransformTag
    

    Method jinit_ViewExistingTag:ViewExistingTag()
        Self.jinit_StoreValidationTransformTag()
        Return Self
    End Method
    

    Method doStartTag:Int()
        Try
            If Self.getCommand() <> Null Then
                If Self.getCommand().compareTo(GLOBALS2_S.jc().VIEW) = 0 Then
                    Self.setName("Validation User View")
                    Self.setObjectFile("views.admin.payment.gateways.SelectExistingValidationView")
                Else
                    Throw New Exception.jinit_Exception("No Such View Command: " + JR.str(Self.getCommand()))
                End If
                Return Super.doStartTag()
            End If
            Throw New Exception.jinit_Exception("Command Null")
        Catch e:Exception
            AbResponseHandler_S.sendJspTagRedirect(Self.pageContext, e)
            Return StoreValidationTransformTag_S.jc().SKIP_BODY
        End Try
        Return 0
    End Method
End Type

Type ViewExistingTag_S
    Global jinst:ViewExistingTag_S

    Function jc:ViewExistingTag_S()
        If jinst = Null Then
            jinst = New ViewExistingTag_S
            jinst.jclinit()
        End If
        Return jinst
    End Function

    Method jclinit()
    End Method
End Type


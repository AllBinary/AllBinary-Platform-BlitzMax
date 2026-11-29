' Generated Code Do Not Modify
' package tags.generic.basket
' juses StoreValidationTransformTag GLOBALS2 Exception AbResponseHandler LicensingException JspTagException

Type MiniBasketTag Extends StoreValidationTransformTag
    

    Method jinit_MiniBasketTag:MiniBasketTag()
        Self.jinit_StoreValidationTransformTag()
        Return Self
    End Method
    

    Method doStartTag:Int()
        Try
            Self.setName("Mini Basket View")
            Self.setObjectFile("views.generic.basket.mini.ValidationView")
            If Self.getCommand() <> Null Then
                If Self.getCommand().compareTo(GLOBALS2_S.jc().VIEW) = 0 Then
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

Type MiniBasketTag_S
    Global jinst:MiniBasketTag_S

    Function jc:MiniBasketTag_S()
        If jinst = Null Then
            jinst = New MiniBasketTag_S
            jinst.jclinit()
        End If
        Return jinst
    End Function

    Method jclinit()
    End Method
End Type


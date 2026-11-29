' Generated Code Do Not Modify
' package tags.generic.basket
' juses StoreValidationTransformTag GLOBALS2 Exception AbResponseHandler JspTagException

Type BasketTag Extends StoreValidationTransformTag
    

    Method jinit_BasketTag:BasketTag()
        Self.jinit_StoreValidationTransformTag()
        Return Self
    End Method
    

    Method doStartTag:Int()
        Try
            Self.setName("Basic Basket View")
            Self.setObjectFile("views.generic.basket.ValidationView")
            If Self.getCommand() <> Null Then
                If Self.getCommand().compareTo(GLOBALS2_S.jc().VIEW) = 0 Then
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

Type BasketTag_S
    Global jinst:BasketTag_S

    Function jc:BasketTag_S()
        If jinst = Null Then
            jinst = New BasketTag_S
            jinst.jclinit()
        End If
        Return jinst
    End Function

    Method jclinit()
    End Method
End Type


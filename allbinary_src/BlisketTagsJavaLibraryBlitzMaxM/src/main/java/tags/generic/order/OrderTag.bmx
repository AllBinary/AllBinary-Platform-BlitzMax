' Generated Code Do Not Modify
' package tags.generic.order
' juses StoreValidationTransformTag GLOBALS2 Exception AbResponseHandler JspTagException

Type OrderTag Extends StoreValidationTransformTag
    

    Method jinit_OrderTag:OrderTag()
        Self.jinit_StoreValidationTransformTag()
        Return Self
    End Method
    

    Method doStartTag:Int()
        Try
            Self.setName("Basic Order View")
            Self.setObjectFile("views.generic.order.ValidationView")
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

Type OrderTag_S
    Global jinst:OrderTag_S

    Function jc:OrderTag_S()
        If jinst = Null Then
            jinst = New OrderTag_S
            jinst.jclinit()
        End If
        Return jinst
    End Function

    Method jclinit()
    End Method
End Type


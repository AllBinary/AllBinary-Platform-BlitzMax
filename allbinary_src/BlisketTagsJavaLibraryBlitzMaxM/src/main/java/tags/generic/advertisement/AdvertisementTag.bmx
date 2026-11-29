' Generated Code Do Not Modify
' package tags.generic.advertisement
' juses StoreValidationTransformTag GLOBALS2 Exception AbResponseHandler JspTagException

Type AdvertisementTag Extends StoreValidationTransformTag
    

    Method jinit_AdvertisementTag:AdvertisementTag()
        Self.jinit_StoreValidationTransformTag()
        Return Self
    End Method
    

    Method doStartTag:Int()
        Try
            Self.setName("Basic Ad View")
            Self.setObjectFile("views.generic.advertisement.ValidationView")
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

Type AdvertisementTag_S
    Global jinst:AdvertisementTag_S

    Function jc:AdvertisementTag_S()
        If jinst = Null Then
            jinst = New AdvertisementTag_S
            jinst.jclinit()
        End If
        Return jinst
    End Function

    Method jclinit()
    End Method
End Type


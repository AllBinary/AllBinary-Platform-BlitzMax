' Generated Code Do Not Modify
' package tags.admin.storefront
' juses StoreValidationTransformTag GLOBALS2 Exception AbResponseHandler LicensingException JspTagException

Type StoreFrontTag Extends StoreValidationTransformTag
    

    Method jinit_StoreFrontTag:StoreFrontTag()
        Self.jinit_StoreValidationTransformTag()
        Return Self
    End Method
    

    Method doStartTag:Int()
        Try
            If Self.getCommand() <> Null Then
                If Self.getCommand().compareTo(Self.commonStrings_t.INSERT) = 0 Then
                    Self.setName("Add Validation StoreFront View")
                    Self.setObjectFile("views.admin.storefront.AddValidationStoreFrontView")
                ElseIf Self.getCommand().compareTo(GLOBALS2_S.jc().VIEW) = 0 Then
                    Throw New Exception.jinit_Exception("View not implemented")
                ElseIf Self.getCommand().compareTo(GLOBALS2_S.jc().EDIT) = 0 Then
                    Self.setName("Edit Validation StoreFront View")
                    Self.setObjectFile("views.admin.storefront.EditValidationStoreFrontView")
                ElseIf Self.getCommand().compareTo(Self.commonStrings_t.UPDATE) = 0 Then
                    Self.setName("Update Validation StoreFront View")
                    Self.setObjectFile("views.admin.storefront.UpdateValidationStoreFrontView")
                ElseIf Self.getCommand().compareTo(Self.commonStrings_t.DELETE__u6) = 0 Then
                    Self.setName("Delete Validation StoreFront View")
                    Self.setObjectFile("views.admin.storefront.DeleteValidationStoreFrontView")
                ElseIf Self.getCommand().compareTo(GLOBALS2_S.jc().BACKUP) = 0 Then
                    Throw New Exception.jinit_Exception("View not implemented")
                ElseIf Self.getCommand().compareTo(GLOBALS2_S.jc().RESTORE) = 0 Then
                    Throw New Exception.jinit_Exception("View not implemented")
                ElseIf Self.getCommand().compareTo(Self.commonStrings_t.DROP) = 0 Then
                    Throw New Exception.jinit_Exception("View not implemented")
                ElseIf Self.getCommand().compareTo(Self.commonStrings_t.CREATE) = 0 Then
                    Throw New Exception.jinit_Exception("View not implemented")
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

Type StoreFrontTag_S
    Global jinst:StoreFrontTag_S

    Function jc:StoreFrontTag_S()
        If jinst = Null Then
            jinst = New StoreFrontTag_S
            jinst.jclinit()
        End If
        Return jinst
    End Function

    Method jclinit()
    End Method
End Type


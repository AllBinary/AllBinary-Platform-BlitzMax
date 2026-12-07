' Generated Code Do Not Modify
' package tags.admin.inventory
' juses StoreValidationTransformTag GLOBALS2 Exception AbResponseHandler LicensingException JspTagException

Type DownloadItemTag Extends StoreValidationTransformTag
    

    Method jinit_DownloadItemTag:DownloadItemTag()
        Self.jinit_StoreValidationTransformTag()
        Return Self
    End Method
    

    Method doStartTag:Int()
        Try
            If Self.getCommand() <> Null Then
                If Self.getCommand().compareTo(GLOBALS2_S.jc().VIEW) = 0 Then
                    Throw New Exception.jinit_Exception("No Such View Command: " + JR.str(Self.getCommand()))
                ElseIf Self.getCommand().compareTo(Self.commonStrings_t.INSERT) = 0 Then
                    Self.setName("Add Inventory Item Validation View")
                    Self.setObjectFile("views.admin.inventory.download.AddFileValidationView")
                ElseIf Self.getCommand().compareTo(Self.commonStrings_t.DELETE__u6) = 0 Then
                    Self.setName("Delete Inventory Item Validation View")
                    Self.setObjectFile("views.admin.inventory.download.DeleteFileValidationView")
                ElseIf Self.getCommand().compareTo(GLOBALS2_S.jc().EDIT) = 0 Then
                    Self.setName("Edit Inventory Item Validation View")
                    Self.setObjectFile("views.admin.inventory.download.EditValidationView")
                ElseIf Self.getCommand().compareTo(GLOBALS2_S.jc().NEW_) = 0 Then
                    Self.setName("New Inventory Item Validation View")
                    Self.setObjectFile("views.admin.inventory.download.NewValidationView")
                ElseIf Self.getCommand().compareTo(Self.commonStrings_t.UPDATE) = 0 Then
                    Self.setName("Update Inventory Item Validation View")
                    Self.setObjectFile("views.admin.inventory.download.UpdateFileValidationView")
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

Type DownloadItemTag_S
    Global jinst:DownloadItemTag_S

    Function jc:DownloadItemTag_S()
        If jinst = Null Then
            jinst = New DownloadItemTag_S
            jinst.jclinit()
        End If
        Return jinst
    End Function

    Method jclinit()
    End Method
End Type


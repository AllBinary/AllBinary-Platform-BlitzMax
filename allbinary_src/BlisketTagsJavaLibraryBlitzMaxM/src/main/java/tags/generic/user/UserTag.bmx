' Generated Code Do Not Modify
' package tags.generic.user
' juses StoreValidationTransformTag UserRoleData GLOBALS2 Exception AbResponseHandler JspTagException

Type UserTag Extends StoreValidationTransformTag
    Field role_UserTag:String
    

    Method jinit_UserTag:UserTag()
        Self.jinit_StoreValidationTransformTag()
        Return Self
    End Method
    

    Method setRole(value:String)
        Self.role_UserTag = value
        Self.getPropertiesHashMap().put(UserRoleData_S.jc().NAME, Self.role_UserTag)
    End Method
    

    Method doStartTag:Int()
        Try
            If Self.getCommand() <> Null Then
                If Self.getCommand().compareTo(GLOBALS2_S.jc().EDIT + GLOBALS2_S.jc().EDIT) = 0 Then
                    Self.setName("Edit Session Validation User View - i.e. User Profile Edit")
                    Self.setObjectFile("views.generic.user.EditValidationView")
                End If
                If Self.getCommand().compareTo(GLOBALS2_S.jc().NEW_) = 0 Then
                    Self.setName("New User View")
                    Self.setObjectFile("views.generic.user.NewUserView")
                ElseIf Self.getCommand().compareTo(Self.commonStrings_t.INSERT) = 0 Then
                    Self.setName("Add Validation User View")
                    Self.setObjectFile("views.generic.user.AddValidationUserView")
                ElseIf Self.getCommand().compareTo(GLOBALS2_S.jc().VIEW) = 0 Then
                    Self.setName("Validation User View")
                    Self.setObjectFile("views.generic.user.ViewValidationUserView")
                ElseIf Self.getCommand().compareTo(GLOBALS2_S.jc().EDIT) = 0 Then
                    Self.setName("Validation User View")
                    Self.setObjectFile("views.generic.user.EditValidationUserView")
                ElseIf Self.getCommand().compareTo(Self.commonStrings_t.UPDATE) = 0 Then
                    Self.setName("Update Validation User View")
                    Self.setObjectFile("views.generic.user.UpdateValidationUserView")
                ElseIf Self.getCommand().compareTo(Self.commonStrings_t.DELETE__u6) = 0 Then
                    Self.setName("Delete Validation User View")
                    Self.setObjectFile("views.generic.user.DeleteValidationUserView")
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
        Catch e:Exception
            AbResponseHandler_S.sendJspTagRedirect(Self.pageContext, e)
            Return StoreValidationTransformTag_S.jc().SKIP_BODY
        End Try
        Return 0
    End Method
End Type

Type UserTag_S
    Global jinst:UserTag_S

    Function jc:UserTag_S()
        If jinst = Null Then
            jinst = New UserTag_S
            jinst.jclinit()
        End If
        Return jinst
    End Function

    Method jclinit()
    End Method
End Type


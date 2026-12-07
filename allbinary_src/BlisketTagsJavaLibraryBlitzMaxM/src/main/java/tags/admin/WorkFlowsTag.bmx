' Generated Code Do Not Modify
' package tags.admin
' juses StoreValidationTransformTag GLOBALS2 Exception AbResponseHandler JspTagException

Type WorkFlowsTag Extends StoreValidationTransformTag
    

    Method jinit_WorkFlowsTag:WorkFlowsTag()
        Self.jinit_StoreValidationTransformTag()
        Return Self
    End Method
    

    Method doStartTag:Int()
        Try
            If Self.getCommand() <> Null Then
                If Self.getCommand().compareTo(GLOBALS2_S.jc().NEW_) = 0 Then
                    Self.setName("New WorkFlow View")
                    Self.setObjectFile("views.admin.workflow.NewView")
                ElseIf Self.getCommand().compareTo(Self.commonStrings_t.INSERT) = 0 Then
                    Self.setName("Add Validation WorkFlow View")
                    Self.setObjectFile("views.admin.workflow.AddValidationView")
                ElseIf Self.getCommand().compareTo(GLOBALS2_S.jc().VIEW) = 0 Then
                    Self.setName("Validation WorkFlow View")
                    Self.setObjectFile("views.admin.workflow.WorkflowsValidationView")
                ElseIf Self.getCommand().compareTo(GLOBALS2_S.jc().EDIT) = 0 Then
                    Self.setName("Validation WorkFlow View")
                    Self.setObjectFile("views.admin.workflow.EditValidationView")
                ElseIf Self.getCommand().compareTo(Self.commonStrings_t.UPDATE) = 0 Then
                    Self.setName("Update Validation WorkFlow View")
                    Self.setObjectFile("views.admin.workflow.UpdateValidationView")
                ElseIf Self.getCommand().compareTo(Self.commonStrings_t.DELETE__u6) = 0 Then
                    Self.setName("Delete Validation WorkFlow View")
                    Self.setObjectFile("views.admin.workflow.DeleteValidationView")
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

Type WorkFlowsTag_S
    Global jinst:WorkFlowsTag_S

    Function jc:WorkFlowsTag_S()
        If jinst = Null Then
            jinst = New WorkFlowsTag_S
            jinst.jclinit()
        End If
        Return jinst
    End Function

    Method jclinit()
    End Method
End Type


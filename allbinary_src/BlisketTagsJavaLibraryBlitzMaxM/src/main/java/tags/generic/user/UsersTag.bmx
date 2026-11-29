' Generated Code Do Not Modify
' package tags.generic.user
' juses StoreValidationTransformTag UserRoleData GLOBALS2 Exception AbResponseHandler JspTagException

Type UsersTag Extends StoreValidationTransformTag
    Field role_UsersTag:String
    

    Method jinit_UsersTag:UsersTag()
        Self.jinit_StoreValidationTransformTag()
        Return Self
    End Method
    

    Method setRole(value:String)
        Self.role_UsersTag = value
    End Method
    

    Method doStartTag:Int()
        Try
            Self.setName("Generic Users View")
            Self.setObjectFile("views.generic.user.UsersValidationView")
            If Self.getCommand() <> Null Then
                Self.getPropertiesHashMap().put(UserRoleData_S.jc().NAME, Self.role_UsersTag)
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

Type UsersTag_S
    Global jinst:UsersTag_S

    Function jc:UsersTag_S()
        If jinst = Null Then
            jinst = New UsersTag_S
            jinst.jclinit()
        End If
        Return jinst
    End Function

    Method jclinit()
    End Method
End Type


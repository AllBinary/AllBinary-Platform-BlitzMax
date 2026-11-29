' Generated Code Do Not Modify
' package admin.tags
' juses TableTag UserHelperFactory UserRoleData EntryData AbResponseHandler Exception JspTagException

Type UserTag Extends TableTag
    Field role_UserTag:String
    Field enable_UserTag:String
    

    Method jinit_UserTag:UserTag()
        Self.jinit_TableTag()
        Self.setTagHelperFactory(New UserHelperFactory.jinit_UserHelperFactory())
        Self.setTagRequestHelperFactory(New UserHelperFactory.jinit_UserHelperFactory())
        Return Self
    End Method
    

    Method setRole(value:String)
        Self.role_UserTag = value
        Self.getPropertiesHashMap().put(UserRoleData_S.jc().NAME, Self.role_UserTag)
    End Method
    

    Method setEnable(value:String)
        Self.enable_UserTag = value
        Self.getPropertiesHashMap().put(EntryData_S.getInstance().ENABLE, Self.enable_UserTag)
    End Method
    

    Method doStartTag:Int()
        Try
            If Self.isEnabled() Then
                Return Super.doStartTag()
            End If
            Return TableTag_S.jc().SKIP_BODY
        Catch e:Exception
            AbResponseHandler_S.sendJspTagRedirect(Self.pageContext, e)
            Return TableTag_S.jc().SKIP_BODY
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


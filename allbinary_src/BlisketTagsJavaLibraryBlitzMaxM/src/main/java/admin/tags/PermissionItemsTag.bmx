' Generated Code Do Not Modify
' package admin.tags
' juses TableTag PermissionItemsHelperFactory PermissionItemsRequestHelperFactory

Type PermissionItemsTag Extends TableTag
    

    Method jinit_PermissionItemsTag:PermissionItemsTag()
        Self.jinit_TableTag()
        Self.setTagHelperFactory(New PermissionItemsHelperFactory.jinit_PermissionItemsHelperFactory())
        Self.setTagRequestHelperFactory(New PermissionItemsRequestHelperFactory.jinit_PermissionItemsRequestHelperFactory())
        Return Self
    End Method
End Type

Type PermissionItemsTag_S
    Global jinst:PermissionItemsTag_S

    Function jc:PermissionItemsTag_S()
        If jinst = Null Then
            jinst = New PermissionItemsTag_S
            jinst.jclinit()
        End If
        Return jinst
    End Function

    Method jclinit()
    End Method
End Type


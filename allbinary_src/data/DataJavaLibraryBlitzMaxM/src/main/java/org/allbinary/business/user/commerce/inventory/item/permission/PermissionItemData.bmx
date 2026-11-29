' Generated Code Do Not Modify
' package org.allbinary.business.user.commerce.inventory.item.permission
' juses

Type PermissionItemData Extends JObject

    Method jinit_PermissionItemData:PermissionItemData()
        Return Self
    End Method
End Type

Type PermissionItemData_S
    Global jinst:PermissionItemData_S
    Field WHO:String
    Field WHAT:String
    Field TYPE_:String
    Field START_TIME:String
    Field END_TIME:String
    Field REMOTE_ADDR:String

    Function jc:PermissionItemData_S()
        If jinst = Null Then
            jinst = New PermissionItemData_S
            jinst.jclinit()
        End If
        Return jinst
    End Function

    Method jclinit()
        Self.WHO = "PERMISSIONSITEM_WHO"
        Self.WHAT = "PERMISSIONSITEM_WHAT"
        Self.TYPE_ = "PERMISSIONSITEM_TYPE"
        Self.START_TIME = "PERMISSIONSITEM_START_TIME"
        Self.END_TIME = "PERMISSIONSITEM_END_TIME"
        Self.REMOTE_ADDR = "PERMISSIONSITEM_REMOTE_ADDR"
    End Method
End Type


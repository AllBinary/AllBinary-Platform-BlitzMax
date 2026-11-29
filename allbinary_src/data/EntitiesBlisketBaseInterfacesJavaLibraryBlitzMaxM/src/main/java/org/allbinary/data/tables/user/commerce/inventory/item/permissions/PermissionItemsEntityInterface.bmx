' Generated Code Do Not Modify
' package org.allbinary.data.tables.user.commerce.inventory.item.permissions
' juses BasicDataTableInterface BasicArrayList HashMap

Interface PermissionItemsEntityInterface Extends BasicDataTableInterface
    Method delete_(value:String)
    Method insert(values:BasicArrayList)
    Method update(updatedValues:HashMap)
End Interface

Type PermissionItemsEntityInterface_S
    Global jinst:PermissionItemsEntityInterface_S

    Function jc:PermissionItemsEntityInterface_S()
        If jinst = Null Then
            jinst = New PermissionItemsEntityInterface_S
            jinst.jclinit()
        End If
        Return jinst
    End Function

    Method jclinit()
    End Method
End Type


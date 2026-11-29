' Generated Code Do Not Modify
' package org.allbinary.data.tables.user.commerce.inventory.item.groups
' juses BasicDataTableInterface BasicArrayList HashMap

Interface BasicGroupItemsEntityInterface Extends BasicDataTableInterface
    Method delete_(value:String)
    Method insert(values:BasicArrayList)
    Method update(updatedValues:HashMap)
End Interface

Type BasicGroupItemsEntityInterface_S
    Global jinst:BasicGroupItemsEntityInterface_S

    Function jc:BasicGroupItemsEntityInterface_S()
        If jinst = Null Then
            jinst = New BasicGroupItemsEntityInterface_S
            jinst.jclinit()
        End If
        Return jinst
    End Function

    Method jclinit()
    End Method
End Type


' Generated Code Do Not Modify
' package org.allbinary.data.tables.user.commerce.inventory.item.customs
' juses BasicDataTableInterface BasicArrayList HashMap

Interface CustomItemsEntityInterface Extends BasicDataTableInterface
    Method delete_(value:String)
    Method insert(values:BasicArrayList)
    Method update(updatedValues:HashMap)
End Interface

Type CustomItemsEntityInterface_S
    Global jinst:CustomItemsEntityInterface_S

    Function jc:CustomItemsEntityInterface_S()
        If jinst = Null Then
            jinst = New CustomItemsEntityInterface_S
            jinst.jclinit()
        End If
        Return jinst
    End Function

    Method jclinit()
    End Method
End Type


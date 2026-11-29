' Generated Code Do Not Modify
' package org.allbinary.data.tables.user.commerce.inventory.item.special
' juses BasicDataTableInterface BasicArrayList HashMap

Interface SpecialItemsEntityInterface Extends BasicDataTableInterface
    Method delete_(value:String)
    Method insert(values:BasicArrayList)
    Method update(updatedValues:HashMap)
End Interface

Type SpecialItemsEntityInterface_S
    Global jinst:SpecialItemsEntityInterface_S

    Function jc:SpecialItemsEntityInterface_S()
        If jinst = Null Then
            jinst = New SpecialItemsEntityInterface_S
            jinst.jclinit()
        End If
        Return jinst
    End Function

    Method jclinit()
    End Method
End Type


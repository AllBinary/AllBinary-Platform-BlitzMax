' Generated Code Do Not Modify
' package org.allbinary.data.tables.user.commerce.inventory.item.options
' juses BasicDataTableInterface BasicArrayList HashMap

Interface BasicOptionItemsEntityInterface Extends BasicDataTableInterface
    Method delete_(value:String)
    Method insert(values:BasicArrayList)
    Method update(updatedValues:HashMap)
End Interface

Type BasicOptionItemsEntityInterface_S
    Global jinst:BasicOptionItemsEntityInterface_S

    Function jc:BasicOptionItemsEntityInterface_S()
        If jinst = Null Then
            jinst = New BasicOptionItemsEntityInterface_S
            jinst.jclinit()
        End If
        Return jinst
    End Function

    Method jclinit()
    End Method
End Type


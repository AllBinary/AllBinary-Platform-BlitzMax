' Generated Code Do Not Modify
' package org.allbinary.data.tables.user.commerce.inventory.item
' juses BasicDataTableInterface ItemInterface MoneyException BasicArrayList StoreFrontInterface Exception HashMap

Interface InventoryEntityInterface Extends BasicDataTableInterface
    Method getItem:ItemInterface(id:String)
    Method getItems:BasicArrayList(storeFrontInterface_l:StoreFrontInterface)
    Method getWeight:String(id:String)
    Method deleteWhere(key:String, value:String)
    Method insert(values:BasicArrayList)
    Method update(updatedValues:HashMap)
End Interface

Type InventoryEntityInterface_S
    Global jinst:InventoryEntityInterface_S

    Function jc:InventoryEntityInterface_S()
        If jinst = Null Then
            jinst = New InventoryEntityInterface_S
            jinst.jclinit()
        End If
        Return jinst
    End Function

    Method jclinit()
    End Method
End Type


' Generated Code Do Not Modify
' package org.allbinary.business.user.commerce.inventory
' juses

Type InventoryData Extends JObject

    Method jinit_InventoryData:InventoryData()
        Return Self
    End Method
End Type

Type InventoryData_S
    Global jinst:InventoryData_S
    Field INVENTORY:String

    Function jc:InventoryData_S()
        If jinst = Null Then
            jinst = New InventoryData_S
            jinst.jclinit()
        End If
        Return jinst
    End Function

    Method jclinit()
        Self.INVENTORY = "INVENTORY"
    End Method
End Type


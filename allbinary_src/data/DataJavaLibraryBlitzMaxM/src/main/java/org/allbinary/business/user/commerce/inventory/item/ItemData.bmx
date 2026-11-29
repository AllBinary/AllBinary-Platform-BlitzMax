' Generated Code Do Not Modify
' package org.allbinary.business.user.commerce.inventory.item
' juses

Type ItemData Extends JObject

    Method jinit_ItemData:ItemData()
        Return Self
    End Method
End Type

Type ItemData_S
    Global jinst:ItemData_S
    Field ITEM:String

    Function jc:ItemData_S()
        If jinst = Null Then
            jinst = New ItemData_S
            jinst.jclinit()
        End If
        Return jinst
    End Function

    Method jclinit()
        Self.ITEM = "ITEM"
    End Method
End Type


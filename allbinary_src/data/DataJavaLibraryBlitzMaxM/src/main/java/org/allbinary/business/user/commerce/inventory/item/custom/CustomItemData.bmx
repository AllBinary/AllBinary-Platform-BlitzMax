' Generated Code Do Not Modify
' package org.allbinary.business.user.commerce.inventory.item.custom
' juses

Type CustomItemData Extends JObject

    Method jinit_CustomItemData:CustomItemData()
        Return Self
    End Method
End Type

Type CustomItemData_S
    Global jinst:CustomItemData_S
    Field PACKAGE:String

    Function jc:CustomItemData_S()
        If jinst = Null Then
            jinst = New CustomItemData_S
            jinst.jclinit()
        End If
        Return jinst
    End Function

    Method jclinit()
        Self.PACKAGE = "CUSTOMITEM_PACKAGE"
    End Method
End Type


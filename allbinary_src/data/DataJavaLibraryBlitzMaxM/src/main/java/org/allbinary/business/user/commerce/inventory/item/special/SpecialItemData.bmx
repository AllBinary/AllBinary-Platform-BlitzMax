' Generated Code Do Not Modify
' package org.allbinary.business.user.commerce.inventory.item.special
' juses

Type SpecialItemData Extends JObject

    Method jinit_SpecialItemData:SpecialItemData()
        Return Self
    End Method
End Type

Type SpecialItemData_S
    Global jinst:SpecialItemData_S
    Field START_TIME:String
    Field END_TIME:String

    Function jc:SpecialItemData_S()
        If jinst = Null Then
            jinst = New SpecialItemData_S
            jinst.jclinit()
        End If
        Return jinst
    End Function

    Method jclinit()
        Self.START_TIME = "SPECIALITEM_START_TIME"
        Self.END_TIME = "SPECIALITEM_END_TIME"
    End Method
End Type


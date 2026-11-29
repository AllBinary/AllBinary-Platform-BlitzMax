' Generated Code Do Not Modify
' package org.allbinary.business.user.commerce.inventory.item.group
' juses

Type BasicGroupItemData Extends JObject

    Method jinit_BasicGroupItemData:BasicGroupItemData()
        Return Self
    End Method
End Type

Type BasicGroupItemData_S
    Global jinst:BasicGroupItemData_S
    Field ITEM_ONE:String
    Field ITEM_TWO:String
    Field ITEM_THREE:String
    Field ITEM_FOUR:String
    Field ITEM_FIVE:String
    Field ITEM_SIX:String
    Field ITEM_SEVEN:String
    Field ITEM_EIGHT:String
    Field ITEM_NINE:String
    Field ITEM_TEN:String

    Function jc:BasicGroupItemData_S()
        If jinst = Null Then
            jinst = New BasicGroupItemData_S
            jinst.jclinit()
        End If
        Return jinst
    End Function

    Method jclinit()
        Self.ITEM_ONE = "BASICGROUPITEM_ONE"
        Self.ITEM_TWO = "BASICGROUPITEM_TWO"
        Self.ITEM_THREE = "BASICGROUPITEM_THREE"
        Self.ITEM_FOUR = "BASICGROUPITEM_FOUR"
        Self.ITEM_FIVE = "BASICGROUPITEM_FIVE"
        Self.ITEM_SIX = "BASICGROUPITEM_SIX"
        Self.ITEM_SEVEN = "BASICGROUPITEM_SEVEN"
        Self.ITEM_EIGHT = "BASICGROUPITEM_EIGHT"
        Self.ITEM_NINE = "BASICGROUPITEM_NINE"
        Self.ITEM_TEN = "BASICGROUPITEM_TEN"
    End Method
End Type


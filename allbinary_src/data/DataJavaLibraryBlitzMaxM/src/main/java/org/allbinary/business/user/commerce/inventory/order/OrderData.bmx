' Generated Code Do Not Modify
' package org.allbinary.business.user.commerce.inventory.order
' juses

Type OrderData Extends JObject

    Method jinit_OrderData:OrderData()
        Return Self
    End Method
End Type

Type OrderData_S
    Global jinst:OrderData_S
    Field ORDERS:String
    Field ORDER:String
    Field ID:String
    Field CUSTOMERCOMMENT:String
    Field CUSTOMERCANCELCOMMENT:String
    Field STORECOMMENT:String
    Field STORECANCELCOMMENT:String

    Function jc:OrderData_S()
        If jinst = Null Then
            jinst = New OrderData_S
            jinst.jclinit()
        End If
        Return jinst
    End Function

    Method jclinit()
        Self.ORDERS = "ORDERS"
        Self.ORDER = "ORDER"
        Self.ID = "ORDER_ID"
        Self.CUSTOMERCOMMENT = "ORDER_CUSTOMER_COMMENT"
        Self.CUSTOMERCANCELCOMMENT = "ORDER_CUSTOMER_CANCEL_COMMENT"
        Self.STORECOMMENT = "ORDER_STORE_COMMENT"
        Self.STORECANCELCOMMENT = "ORDER_STORE_CANCEL_COMMENT"
    End Method
End Type


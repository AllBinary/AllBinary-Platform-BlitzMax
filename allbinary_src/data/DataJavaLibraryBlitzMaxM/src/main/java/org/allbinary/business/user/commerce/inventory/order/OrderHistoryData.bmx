' Generated Code Do Not Modify
' package org.allbinary.business.user.commerce.inventory.order
' juses

Type OrderHistoryData Extends JObject

    Method jinit_OrderHistoryData:OrderHistoryData()
        Return Self
    End Method
End Type

Type OrderHistoryData_S
    Global jinst:OrderHistoryData_S
    Field MAXIDLEN:Int
    Field DATEDELTA:String
    Field DATETYPE:String
    Field TYPELONG:String
    Field TYPECAESAR:String
    Field TODATE:String
    Field FROMHOUR:String
    Field FROMDAY:String
    Field FROMMONTH:String
    Field FROMYEAR:String
    Field TOHOUR:String
    Field TODAY:String
    Field TOMONTH:String
    Field TOYEAR:String
    Field ORDERHISTORY:String
    Field SHIPPEDDATE:String
    Field ORDERDATE:String
    Field TRANSDATE:String
    Field CANCELDATE:String
    Field SHIPPEDDATEFORMATTED:String
    Field ORDERDATEFORMATTED:String
    Field TRANSDATEFORMATTED:String
    Field CANCELDATEFORMATTED:String
    Field SUBTOTAL:String
    Field SHIPPINGCOST:String
    Field TAX:String
    Field TOTAL:String
    Field CANCELINFO:String
    Field CANCELTYPE:String
    Field STATUS:String
    Field PREPROCESSINGNAME:String
    Field PROCESSINGNAME:String
    Field CANCELLEDNAME:String
    Field PARTIALLYSHIPPEDNAME:String
    Field SHIPPEDNAME:String
    Field PREPROCESSING:String
    Field PROCESSING:String
    Field CANCELLED:String
    Field PARTIALLYSHIPPED:String
    Field SHIPPED:String
    Field SETSTATUS:String

    Function jc:OrderHistoryData_S()
        If jinst = Null Then
            jinst = New OrderHistoryData_S
            jinst.jclinit()
        End If
        Return jinst
    End Function

    Method jclinit()
        Self.MAXIDLEN = 19
        Self.DATEDELTA = "DATE_DELTA"
        Self.DATETYPE = "DATE_TYPE"
        Self.TYPELONG = "TYPE_LONG"
        Self.TYPECAESAR = "TYPE_CAESAR"
        Self.TODATE = "TO_DATE"
        Self.FROMHOUR = "FROM_HOUR"
        Self.FROMDAY = "FROM_DAY"
        Self.FROMMONTH = "FROM_MONTH"
        Self.FROMYEAR = "FROM_YEAR"
        Self.TOHOUR = "TO_HOUR"
        Self.TODAY = "TO_DAY"
        Self.TOMONTH = "TO_MONTH"
        Self.TOYEAR = "TO_YEAR"
        Self.ORDERHISTORY = "ORDERHISTORY"
        Self.SHIPPEDDATE = "ORDERHISTORY_SHIPPED_DATE"
        Self.ORDERDATE = "ORDERHISTORY_ORDER_DATE"
        Self.TRANSDATE = "ORDERHISTORY_TRANS_DATE"
        Self.CANCELDATE = "ORDERHISTORY_CANCEL_DATE"
        Self.SHIPPEDDATEFORMATTED = "ORDERHISTORY_SHIPPED_DATE_FORMATTED"
        Self.ORDERDATEFORMATTED = "ORDERHISTORY_ORDER_DATE_FORMATTED"
        Self.TRANSDATEFORMATTED = "ORDERHISTORY_TRANS_DATE_FORMATTED"
        Self.CANCELDATEFORMATTED = "ORDERHISTORY_CANCEL_DATE_FORMATTED"
        Self.SUBTOTAL = "ORDERHISTORY_SUB_TOTAL"
        Self.SHIPPINGCOST = "ORDERHISTORY_SHIPPING_COST"
        Self.TAX = "ORDERHISTORY_TAX"
        Self.TOTAL = "ORDERHISTORY_TOTAL"
        Self.CANCELINFO = "ORDERHISTORY_CANCEL_INFO"
        Self.CANCELTYPE = "ORDERHISTORY_CANCEL_TYPE"
        Self.STATUS = "ORDERHISTORY_STATUS"
        Self.PREPROCESSINGNAME = "PREPROCESSING"
        Self.PROCESSINGNAME = "PROCESSING"
        Self.CANCELLEDNAME = "CANCELLED"
        Self.PARTIALLYSHIPPEDNAME = "PARTIALLYSHIPPED"
        Self.SHIPPEDNAME = "SHIPPED"
        Self.PREPROCESSING = "Order Preprocessing"
        Self.PROCESSING = "Order Processing"
        Self.CANCELLED = "Order Cancelled"
        Self.PARTIALLYSHIPPED = "Order Partially Shipped"
        Self.SHIPPED = "Order Shipped"
        Self.SETSTATUS = "Set Status"
    End Method
End Type


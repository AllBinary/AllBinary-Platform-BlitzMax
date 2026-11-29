' Generated Code Do Not Modify
' package org.allbinary.business.user.commerce.inventory.order
' juses OrderItemsEntity OrderHistoryEntity OrderIdGenerator Order Exception

Type OrderProcessorUtil Extends JObject
    Field ORDER_PROCESSED_OrderProcessorUtil:String

    ' Java field initializers and instance blocks run after the super constructor
    Method jfields_OrderProcessorUtil()
        Self.ORDER_PROCESSED_OrderProcessorUtil = "Order Processed"
    End Method

    Method jinit_OrderProcessorUtil:OrderProcessorUtil()
        Self.jfields_OrderProcessorUtil()
        Return Self
    End Method
    

    Method process:String(userName:String, order_l:Order)
        Local orderItems:OrderItemsEntity = New OrderItemsEntity.jinit_OrderItemsEntity()
        Local orderHistory:OrderHistoryEntity = New OrderHistoryEntity.jinit_OrderHistoryEntity()
        order_l.setId(New OrderIdGenerator.jinit_OrderIdGenerator().getNext())
        orderItems.insert(userName, order_l)
        orderHistory.insert(userName, order_l)
        Return Self.ORDER_PROCESSED_OrderProcessorUtil
    End Method
End Type

Type OrderProcessorUtil_S
    Global jinst:OrderProcessorUtil_S
    Field instance:OrderProcessorUtil

    Function jc:OrderProcessorUtil_S()
        If jinst = Null Then
            jinst = New OrderProcessorUtil_S
            jinst.jclinit()
        End If
        Return jinst
    End Function

    Method jclinit()
        Self.instance = New OrderProcessorUtil.jinit_OrderProcessorUtil()
    End Method
    

    Function getInstance:OrderProcessorUtil()
        Return OrderProcessorUtil_S.jc().instance
    End Function
End Type


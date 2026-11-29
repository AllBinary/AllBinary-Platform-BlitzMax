' Generated Code Do Not Modify
' package views.generic.order
' juses OrderView ValidationComponentInterface LogUtil TransformInfoInterface Exception JBoolean OrderHistoryFactory OrderItemsEntity LogConfigTypes LogConfigTypeFactory StringMaker Document Node

Type ValidationView Extends OrderView Implements ValidationComponentInterface
    ' logUtil is the field of OrderView

    ' Java field initializers and instance blocks run after the super constructor
    Method jfields_ValidationView()
        Self.logUtil_t = LogUtil_S.getInstance()
    End Method
    

    Method jinit_ValidationView:ValidationView(transformInfoInterface_l:TransformInfoInterface)
        Self.jinit_OrderView(transformInfoInterface_l)
        Self.jfields_ValidationView()
        Return Self
    End Method
    

    Method isValid:JBoolean()
        Try
            Local valid:JBoolean = JBoolean_S.jc().TRUE_
            If Self.order_t.isIdValid() = JBoolean_S.jc().FALSE_ Then
                Return JBoolean_S.jc().FALSE_
            Else
                Self.orderHistory_t = OrderHistoryFactory_S.getInstance(Self.order_t.getId())
                If (Self.orderHistory_t = Null) Or (Self.orderHistory_t.isValid() = JBoolean_S.jc().FALSE_) Then
                    Return JBoolean_S.jc().FALSE_
                End If
                Local orderItems:OrderItemsEntity = New OrderItemsEntity.jinit_OrderItemsEntity()
                Self.basketReview_t = orderItems.getBasketReview(Self.order_t.getId())
                If (Self.basketReview_t = Null) Or (Self.basketReview_t.isValid() = JBoolean_S.jc().FALSE_) Then
                    Return JBoolean_S.jc().FALSE_
                End If
            End If
            Return valid
        Catch e:Exception
            If LogConfigTypes_S.jc().LOGGING.contains(LogConfigTypeFactory_S.getInstance().VIEWERROR) Then
                Self.logUtil_t.put("Failed to validate form", Self, Self.commonStrings_t.IS_VALID, e)
            End If
            Return JBoolean_S.jc().FALSE_
        End Try
        Return Null
    End Method
    

    Method validationInfo:String()
        Try
            Local stringBuffer:StringMaker = New StringMaker.jinit_StringMaker()
            If Self.order_t.isIdValid() = JBoolean_S.jc().FALSE_ Then
                stringBuffer.append(Self.order_t.getIdValidationInfo())
            Else
                Self.orderHistory_t = OrderHistoryFactory_S.getInstance(Self.order_t.getId())
                If (Self.orderHistory_t = Null) Or (Self.orderHistory_t.isValid() = JBoolean_S.jc().FALSE_) Then
                    stringBuffer.append("Order History data error for: ")
                    stringBuffer.append(Self.order_t.getId())
                    stringBuffer.append("<br />")
                End If
                Local orderItems:OrderItemsEntity = New OrderItemsEntity.jinit_OrderItemsEntity()
                Self.basketReview_t = orderItems.getBasketReview(Self.order_t.getId())
                If Self.basketReview_t = Null Then
                    stringBuffer.append("Order Items data error - does not exist for: ")
                    stringBuffer.append(Self.order_t.getId())
                    stringBuffer.append("<br />")
                ElseIf Self.basketReview_t.isValid() = JBoolean_S.jc().FALSE_ Then
                    stringBuffer.append("Order Items data error - not valid for: ")
                    stringBuffer.append(Self.order_t.getId())
                    stringBuffer.append("<br />")
                End If
            End If
            Return stringBuffer.toString()
        Catch e:Exception
            If LogConfigTypes_S.jc().LOGGING.contains(LogConfigTypeFactory_S.getInstance().VIEWERROR) Then
                Self.logUtil_t.put("Failed to generate validation error info", Self, "validationInfo()", e)
            End If
            Return "Error Validating Form"
        End Try
        Return ""
    End Method
    

    Method toValidationInfoDoc:Document()
        Return Null
    End Method
    

    Method toValidationInfoNode:Node(document_l:Document)
        Return Null
    End Method
    

    Method getTransformInfoInterface:TransformInfoInterface()
        Return Super.getTransformInfoInterface()
    End Method
End Type

Type ValidationView_S
    Global jinst:ValidationView_S

    Function jc:ValidationView_S()
        If jinst = Null Then
            jinst = New ValidationView_S
            jinst.jclinit()
        End If
        Return jinst
    End Function

    Method jclinit()
    End Method
End Type


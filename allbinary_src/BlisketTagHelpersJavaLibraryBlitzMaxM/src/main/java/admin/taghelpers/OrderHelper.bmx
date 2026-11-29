' Generated Code Do Not Modify
' package admin.taghelpers
' juses TagHelper LogUtil WeblisketSession StoreFrontInterface HashMap PageContext HttpServletRequest StoreFrontData StringValidationUtil StoreFrontFactory JBoolean OrderInterface PaymentGatewayData PaymentGatewayEntityFactory PaymentGatewayEntity BasicArrayList BasicPaymentType PaymentGatewayInterface LogConfigTypes LogConfigTypeFactory StringMaker Exception OrderProcessorUtil Order

Type OrderHelper Extends TagHelper
    Field logUtil_t:LogUtil
    Field weblisketSession_OrderHelper_t:WeblisketSession
    Field storeFrontInterface_OrderHelper_t:StoreFrontInterface
    Field propertiesHashMap_OrderHelper:HashMap
    Field pageContext_OrderHelper_t:PageContext
    Field request_OrderHelper:HttpServletRequest

    ' Java field initializers and instance blocks run after the super constructor
    Method jfields_OrderHelper()
        Self.logUtil_t = LogUtil_S.getInstance()
    End Method
    

    Method jinit_OrderHelper:OrderHelper(propertiesHashMap:HashMap, pageContext_l:PageContext)
        Self.jinit_TagHelper()
        Self.jfields_OrderHelper()
        Self.propertiesHashMap_OrderHelper = propertiesHashMap
        Self.pageContext_OrderHelper_t = pageContext_l
        Self.request_OrderHelper = HttpServletRequest(pageContext_l.getRequest())
        Local storeName:String = String(propertiesHashMap.get(StoreFrontData_S.getInstance().NAME))
        If (Not StringValidationUtil_S.getInstance().isEmpty(storeName)) Then
            Self.storeFrontInterface_OrderHelper_t = StoreFrontFactory_S.getInstance(storeName)
        End If
        Self.weblisketSession_OrderHelper_t = New WeblisketSession.jinit_WeblisketSession(Self.propertiesHashMap_OrderHelper, Self.pageContext_OrderHelper_t)
        Return Self
    End Method
    

    Method setPaymentGateway:JBoolean()
        Try
            Local paymentGatewayBoolean:JBoolean = JBoolean_S.jc().FALSE_
            Local orderInterface_l:OrderInterface = Self.weblisketSession_OrderHelper_t.getOrder()
            Local requestPaymentGateway:String = String(Self.request_OrderHelper.getParameter(PaymentGatewayData_S.jc().NAME.toString()))
            If (Not StringValidationUtil_S.getInstance().isEmpty(requestPaymentGateway)) Then
                Self.weblisketSession_OrderHelper_t.setPaymentMethod(requestPaymentGateway)
                orderInterface_l.setPaymentMethod(requestPaymentGateway)
                paymentGatewayBoolean = JBoolean_S.jc().TRUE_
            End If
            Local paymentGatewayEntityInterface:PaymentGatewayEntity = PaymentGatewayEntity(PaymentGatewayEntityFactory_S.getInstance())
            Local paymentTypeVector:BasicArrayList = paymentGatewayEntityInterface.findPaymentTypeVectorByStore(Self.weblisketSession_OrderHelper_t.getStoreName())
            If paymentTypeVector.size() = 1 Then
                Local paymentType:BasicPaymentType = BasicPaymentType(paymentTypeVector.get(0))
                Local paymentGatewayInterface_l:PaymentGatewayInterface = PaymentGatewayInterface(paymentGatewayEntityInterface.getPaymentGatewayInterface(Self.weblisketSession_OrderHelper_t.getStoreName(), paymentType))
                Local paymentGateway:String = paymentGatewayInterface_l.getName()
                Self.weblisketSession_OrderHelper_t.setPaymentMethod(paymentGateway)
                orderInterface_l.setPaymentMethod(paymentGateway)
                paymentGatewayBoolean = JBoolean_S.jc().TRUE_
            End If
            If LogConfigTypes_S.jc().LOGGING.contains(LogConfigTypeFactory_S.getInstance().SQLTAGS) Then
                Local stringBuffer:StringMaker = New StringMaker.jinit_StringMaker()
                stringBuffer.append("Successfully set PaymentGateway Order: ")
                stringBuffer.append(orderInterface_l.getId())
                stringBuffer.append(" to: ")
                stringBuffer.append(orderInterface_l.getPaymentMethod())
                Self.logUtil_t.putF(stringBuffer.toString(), Self, "setPaymentGateway()")
            End If
            Return paymentGatewayBoolean
        Catch e:Exception
            If LogConfigTypes_S.jc().LOGGING.contains(LogConfigTypeFactory_S.getInstance().SQLTAGSERROR) Then
                Local stringBuffer:StringMaker = New StringMaker.jinit_StringMaker()
                stringBuffer.append("Failed to set PaymentGateway for Order: ")
                Try
                    Local orderInterface_l:OrderInterface = Self.weblisketSession_OrderHelper_t.getOrder()
                    If orderInterface_l <> Null Then
                        stringBuffer.append(orderInterface_l.getId())
                        stringBuffer.append(" to: ")
                        stringBuffer.append(orderInterface_l.getPaymentMethod())
                    End If
                Catch ex:Exception
                    stringBuffer.append(" Exception Getting")
                End Try
                Self.logUtil_t.put(stringBuffer.toString(), Self, "setPaymentGateway()", e)
            End If
            Return JBoolean_S.jc().FALSE_
        End Try
        Return Null
    End Method
    

    Method process:String()
        Try
            Local order_l:OrderInterface = Self.weblisketSession_OrderHelper_t.getOrder()
            order_l.setStoreName(Self.storeFrontInterface_OrderHelper_t.getName())
            Local result:String = OrderProcessorUtil_S.getInstance().process(Self.weblisketSession_OrderHelper_t.getUserName(), Order(order_l))
            If LogConfigTypes_S.jc().LOGGING.contains(LogConfigTypeFactory_S.getInstance().SQLTAGS) Then
                Self.logUtil_t.putF("Successfully Processed Order: " + result, Self, "processOrder()")
            End If
            Return result
        Catch e:Exception
            Local stringBuffer:StringMaker = New StringMaker.jinit_StringMaker()
            stringBuffer.append("Failed to Process Order: ")
            Try
                stringBuffer.append(Self.weblisketSession_OrderHelper_t.getOrder().getId())
            Catch ex:Exception
                stringBuffer.append(" Exception Getting Id")
            End Try
            Local error:String = stringBuffer.toString()
            If LogConfigTypes_S.jc().LOGGING.contains(LogConfigTypeFactory_S.getInstance().SQLTAGSERROR) Then
                Self.logUtil_t.put(Self.commonStrings_t.EXCEPTION, Self, Self.commonStrings_t.PROCESS, e)
            End If
            Return error
        End Try
        Return ""
    End Method
End Type

Type OrderHelper_S
    Global jinst:OrderHelper_S

    Function jc:OrderHelper_S()
        If jinst = Null Then
            jinst = New OrderHelper_S
            jinst.jclinit()
        End If
        Return jinst
    End Function

    Method jclinit()
    End Method
End Type


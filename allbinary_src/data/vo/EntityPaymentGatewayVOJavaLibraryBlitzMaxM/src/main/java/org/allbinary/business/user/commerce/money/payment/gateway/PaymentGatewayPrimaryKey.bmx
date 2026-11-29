' Generated Code Do Not Modify
' package org.allbinary.business.user.commerce.money.payment.gateway
' juses Serializable StringMaker StoreFront CommonSeps PaymentGateway

Type PaymentGatewayPrimaryKey Extends JObject Implements Serializable
    Field storeName_PaymentGatewayPrimaryKey:String
    Field name_PaymentGatewayPrimaryKey:String
    

    Method jinit_PaymentGatewayPrimaryKey:PaymentGatewayPrimaryKey(storeName:String, gatewayName:String)
        Self.setStoreName(storeName)
        Self.setName(gatewayName)
        Return Self
    End Method
    

    Method getStoreName:String()
        Return Self.storeName_PaymentGatewayPrimaryKey
    End Method
    

    Method setStoreName(storeName:String)
        Self.storeName_PaymentGatewayPrimaryKey = storeName
    End Method
    

    Method getName:String()
        Return Self.name_PaymentGatewayPrimaryKey
    End Method
    

    Method setName(name:String)
        Self.name_PaymentGatewayPrimaryKey = name
    End Method
    

    Method toString:String()
        Local stringBuffer:StringMaker = New StringMaker.jinit_StringMaker()
        stringBuffer.append("PaymentGatewayPrimaryKey".getName())
        stringBuffer.append("StoreFront".getName())
        stringBuffer.append(" =")
        stringBuffer.append(Self.getStoreName())
        stringBuffer.append(CommonSeps_S.getInstance().SPACE)
        stringBuffer.append("PaymentGateway".getName())
        stringBuffer.append("=")
        stringBuffer.append(Self.getName())
        Return stringBuffer.toString()
    End Method
End Type

Type PaymentGatewayPrimaryKey_S
    Global jinst:PaymentGatewayPrimaryKey_S

    Function jc:PaymentGatewayPrimaryKey_S()
        If jinst = Null Then
            jinst = New PaymentGatewayPrimaryKey_S
            jinst.jclinit()
        End If
        Return jinst
    End Function

    Method jclinit()
    End Method
End Type


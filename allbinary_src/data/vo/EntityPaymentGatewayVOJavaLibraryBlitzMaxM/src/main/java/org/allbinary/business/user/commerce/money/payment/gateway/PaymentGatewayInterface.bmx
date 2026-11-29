' Generated Code Do Not Modify
' package org.allbinary.business.user.commerce.money.payment.gateway
' juses TableMappingInterface HashMap Exception BasicArrayList

Interface PaymentGatewayInterface Extends TableMappingInterface
    Method getEnable:String()
    Method getStoreName:String()
    Method getName:String()
    Method getPaymentMethod:String()
    Method getMode:String()
    Method getTestProtocol:String()
    Method getTestServer:String()
    Method getTestPort:String()
    Method getTestPath:String()
    Method getServerProtocol:String()
    Method getServer:String()
    Method getServerPort:String()
    Method getServerPath:String()
    Method getUserName:String()
    Method getPassword:String()
    Method getProxyProtocol:String()
    Method getProxyServer:String()
    Method getProxyPath:String()
    Method getProxyPort:String()
    Method getProxyUserName:String()
    Method getProxyPassword:String()
    Method getTimeout:String()
    Method getProxyTimeout:String()
    Method getSpecial1:String()
    Method getSpecial2:String()
    Method getSpecial3:String()
    Method getSpecial4:String()
    Method getSpecial5:String()
    Method getSpecial6:String()
    Method getSpecial7:String()
    Method getSpecial8:String()
    Method getSpecial9:String()
    Method getLastModified:String()
    Method getTimeEntered:String()
    Method setEnable(value:String)
    Method setStoreName(value:String)
    Method setName(value:String)
    Method setPaymentMethod(value:String)
    Method setMode(value:String)
    Method setTestProtocol(value:String)
    Method setTestServer(value:String)
    Method setTestPort(value:String)
    Method setTestPath(value:String)
    Method setServerProtocol(value:String)
    Method setServer(value:String)
    Method setServerPort(value:String)
    Method setServerPath(value:String)
    Method setUserName(value:String)
    Method setPassword(value:String)
    Method setProxyProtocol(value:String)
    Method setProxyServer(value:String)
    Method setProxyPath(value:String)
    Method setProxyPort(value:String)
    Method setProxyUserName(value:String)
    Method setProxyPassword(value:String)
    Method setTimeout(value:String)
    Method setProxyTimeout(value:String)
    Method setSpecial1(value:String)
    Method setSpecial2(value:String)
    Method setSpecial3(value:String)
    Method setSpecial4(value:String)
    Method setSpecial5(value:String)
    Method setSpecial6(value:String)
    Method setSpecial7(value:String)
    Method setSpecial8(value:String)
    Method setSpecial9(value:String)
    Method setLastModified(value:String)
    Method setTimeEntered(value:String)
    Method toHashMap:HashMap(isEncrypted:Int)
    Method toVector:BasicArrayList(isEncrypted:Int)
End Interface

Type PaymentGatewayInterface_S
    Global jinst:PaymentGatewayInterface_S

    Function jc:PaymentGatewayInterface_S()
        If jinst = Null Then
            jinst = New PaymentGatewayInterface_S
            jinst.jclinit()
        End If
        Return jinst
    End Function

    Method jclinit()
    End Method
End Type


' Generated Code Do Not Modify
' package org.allbinary.business.user.commerce.money.payment.gateway
' juses

Type PaymentGatewayData Extends JObject
    Field key_PaymentGatewayData:String
    

    Method jinit_PaymentGatewayData:PaymentGatewayData(value:String)
        Self.key_PaymentGatewayData = value
        Return Self
    End Method
    

    Method toString:String()
        Return Self.key_PaymentGatewayData
    End Method
End Type

Type PaymentGatewayData_S
    Global jinst:PaymentGatewayData_S
    Field CRYPTNUM:Int
    Field ID:PaymentGatewayData
    Field NAME:PaymentGatewayData
    Field VALUE:PaymentGatewayData
    Field PAYMENTTRANSACTIONINTERFACEFACTORYINTERFACE:PaymentGatewayData
    Field PAYMENTPROCESSORINTERFACEFACTORYINTERFACE:PaymentGatewayData
    Field MODE:PaymentGatewayData
    Field SERVERPROTOCOL:PaymentGatewayData
    Field SERVER:PaymentGatewayData
    Field SERVERPORT:PaymentGatewayData
    Field SERVERPATH:PaymentGatewayData
    Field TESTPROTOCOL:PaymentGatewayData
    Field TESTSERVER:PaymentGatewayData
    Field TESTPORT:PaymentGatewayData
    Field TESTPATH:PaymentGatewayData
    Field TIMEOUT:PaymentGatewayData
    Field PROXYPROTOCOL:PaymentGatewayData
    Field PROXYSERVER:PaymentGatewayData
    Field PROXYPATH:PaymentGatewayData
    Field PROXYUSERNAME:PaymentGatewayData
    Field PROXYPASSWORD:PaymentGatewayData
    Field PROXYPORT:PaymentGatewayData
    Field PROXYTIMEOUT:PaymentGatewayData
    Field SPECIAL1:PaymentGatewayData
    Field SPECIAL2:PaymentGatewayData
    Field SPECIAL3:PaymentGatewayData
    Field SPECIAL4:PaymentGatewayData
    Field SPECIAL5:PaymentGatewayData
    Field SPECIAL6:PaymentGatewayData
    Field SPECIAL7:PaymentGatewayData
    Field SPECIAL8:PaymentGatewayData
    Field SPECIAL9:PaymentGatewayData

    Function jc:PaymentGatewayData_S()
        If jinst = Null Then
            jinst = New PaymentGatewayData_S
            jinst.jclinit()
        End If
        Return jinst
    End Function

    Method jclinit()
        Self.CRYPTNUM = 5
        Self.ID = New PaymentGatewayData.jinit_PaymentGatewayData("PAYMENTGATEWAY_ID")
        Self.NAME = New PaymentGatewayData.jinit_PaymentGatewayData("PAYMENTGATEWAY_NAME")
        Self.VALUE = New PaymentGatewayData.jinit_PaymentGatewayData("PAYMENTGATEWAY_VALUE")
        Self.PAYMENTTRANSACTIONINTERFACEFACTORYINTERFACE = New PaymentGatewayData.jinit_PaymentGatewayData("PAYMENTGATEWAY_PAYMENTTRANSACTIONINTERFACEFACTORYINTERFACE")
        Self.PAYMENTPROCESSORINTERFACEFACTORYINTERFACE = New PaymentGatewayData.jinit_PaymentGatewayData("PAYMENTGATEWAY_PAYMENTPROCESSORINTERFACEFACTORYINTERFACE")
        Self.MODE = New PaymentGatewayData.jinit_PaymentGatewayData("MODE")
        Self.SERVERPROTOCOL = New PaymentGatewayData.jinit_PaymentGatewayData("SERVERPROTOCOL")
        Self.SERVER = New PaymentGatewayData.jinit_PaymentGatewayData("SERVER")
        Self.SERVERPORT = New PaymentGatewayData.jinit_PaymentGatewayData("SERVERPORT")
        Self.SERVERPATH = New PaymentGatewayData.jinit_PaymentGatewayData("SERVERPATH")
        Self.TESTPROTOCOL = New PaymentGatewayData.jinit_PaymentGatewayData("TESTSERVERPROTOCOL")
        Self.TESTSERVER = New PaymentGatewayData.jinit_PaymentGatewayData("TESTSERVER")
        Self.TESTPORT = New PaymentGatewayData.jinit_PaymentGatewayData("TESTPORT")
        Self.TESTPATH = New PaymentGatewayData.jinit_PaymentGatewayData("TESTSERVERPATH")
        Self.TIMEOUT = New PaymentGatewayData.jinit_PaymentGatewayData("TIMEOUT")
        Self.PROXYPROTOCOL = New PaymentGatewayData.jinit_PaymentGatewayData("PROXYPROTOCOL")
        Self.PROXYSERVER = New PaymentGatewayData.jinit_PaymentGatewayData("PROXYSERVER")
        Self.PROXYPATH = New PaymentGatewayData.jinit_PaymentGatewayData("PROXYPATH")
        Self.PROXYUSERNAME = New PaymentGatewayData.jinit_PaymentGatewayData("PROXYUSERNAME")
        Self.PROXYPASSWORD = New PaymentGatewayData.jinit_PaymentGatewayData("PROXYPASSWORD")
        Self.PROXYPORT = New PaymentGatewayData.jinit_PaymentGatewayData("PROXYPORT")
        Self.PROXYTIMEOUT = New PaymentGatewayData.jinit_PaymentGatewayData("PROXYTIMEOUT")
        Self.SPECIAL1 = New PaymentGatewayData.jinit_PaymentGatewayData("SPECIAL1")
        Self.SPECIAL2 = New PaymentGatewayData.jinit_PaymentGatewayData("SPECIAL2")
        Self.SPECIAL3 = New PaymentGatewayData.jinit_PaymentGatewayData("SPECIAL3")
        Self.SPECIAL4 = New PaymentGatewayData.jinit_PaymentGatewayData("SPECIAL4")
        Self.SPECIAL5 = New PaymentGatewayData.jinit_PaymentGatewayData("SPECIAL5")
        Self.SPECIAL6 = New PaymentGatewayData.jinit_PaymentGatewayData("SPECIAL6")
        Self.SPECIAL7 = New PaymentGatewayData.jinit_PaymentGatewayData("SPECIAL7")
        Self.SPECIAL8 = New PaymentGatewayData.jinit_PaymentGatewayData("SPECIAL8")
        Self.SPECIAL9 = New PaymentGatewayData.jinit_PaymentGatewayData("SPECIAL9")
    End Method
End Type


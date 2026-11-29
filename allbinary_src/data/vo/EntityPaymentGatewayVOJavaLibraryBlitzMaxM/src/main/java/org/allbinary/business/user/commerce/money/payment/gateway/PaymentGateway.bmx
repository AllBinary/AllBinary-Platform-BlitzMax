' Generated Code Do Not Modify
' package org.allbinary.business.user.commerce.money.payment.gateway
' juses PaymentGatewayInterface HashMap StringUtil StoreFrontData PaymentGatewayData EntryData PaymentData UserData Exception StdUtil SuperCrypt BasicArrayList BasicArrayListD PaymentGatewayPrimaryKey

Type PaymentGateway Extends JObject Implements PaymentGatewayInterface
    Field storeName_PaymentGateway:String
    Field name_PaymentGateway:String
    Field enable_PaymentGateway:String
    Field paymentMethod_PaymentGateway:String
    Field mode_PaymentGateway:String
    Field testProtocol_PaymentGateway:String
    Field testServer_PaymentGateway:String
    Field testPort_PaymentGateway:String
    Field testPath_PaymentGateway:String
    Field serverProtocol_PaymentGateway:String
    Field server_PaymentGateway:String
    Field serverPort_PaymentGateway:String
    Field serverPath_PaymentGateway:String
    Field timeout_PaymentGateway:String
    Field userName_PaymentGateway:String
    Field password_PaymentGateway:String
    Field proxyProtocol_PaymentGateway:String
    Field proxyServer_PaymentGateway:String
    Field proxyPort_PaymentGateway:String
    Field proxyPath_PaymentGateway:String
    Field proxyUserName_PaymentGateway:String
    Field proxyPassword_PaymentGateway:String
    Field proxyTimeout_PaymentGateway:String
    Field special1_PaymentGateway:String
    Field special2_PaymentGateway:String
    Field special3_PaymentGateway:String
    Field special4_PaymentGateway:String
    Field special5_PaymentGateway:String
    Field special6_PaymentGateway:String
    Field special7_PaymentGateway:String
    Field special8_PaymentGateway:String
    Field special9_PaymentGateway:String
    Field lastModified_PaymentGateway:String
    Field timeEntered_PaymentGateway:String
    

    Method jinit_PaymentGateway:PaymentGateway(hashMap_l:HashMap)
        Self.getFormData(hashMap_l)
        Return Self
    End Method
    

    Method getFormData(hashMap_l:HashMap)
        Local stringUtil_l:StringUtil = StringUtil_S.getInstance()
        Local empty:String = stringUtil_l.EMPTY_STRING
        Self.storeName_PaymentGateway = String(hashMap_l.get(StoreFrontData_S.getInstance().NAME.toString()))
        Self.name_PaymentGateway = String(hashMap_l.get(PaymentGatewayData_S.jc().NAME.toString()))
        Self.enable_PaymentGateway = stringUtil_l.getNonNull(String(hashMap_l.get(EntryData_S.getInstance().ENABLE)))
        Self.paymentMethod_PaymentGateway = stringUtil_l.getNonNull(String(hashMap_l.get(PaymentData_S.jc().METHOD_)))
        Self.mode_PaymentGateway = stringUtil_l.getNonNull(String(hashMap_l.get(PaymentGatewayData_S.jc().MODE.toString())))
        Self.testProtocol_PaymentGateway = stringUtil_l.getNonNull(String(hashMap_l.get(PaymentGatewayData_S.jc().TESTPROTOCOL.toString())))
        Self.testServer_PaymentGateway = stringUtil_l.getNonNull(String(hashMap_l.get(PaymentGatewayData_S.jc().TESTSERVER.toString())))
        Self.testPort_PaymentGateway = stringUtil_l.getNonNull(String(hashMap_l.get(PaymentGatewayData_S.jc().TESTPORT.toString())))
        Self.testPath_PaymentGateway = String(hashMap_l.get(PaymentGatewayData_S.jc().TESTPATH.toString()))
        If Self.testPath_PaymentGateway = Null Then
            Self.testPath_PaymentGateway = empty
        End If
        Self.serverProtocol_PaymentGateway = String(hashMap_l.get(PaymentGatewayData_S.jc().SERVERPROTOCOL.toString()))
        If Self.serverProtocol_PaymentGateway = Null Then
            Self.serverProtocol_PaymentGateway = empty
        End If
        Self.server_PaymentGateway = String(hashMap_l.get(PaymentGatewayData_S.jc().SERVER.toString()))
        If Self.server_PaymentGateway = Null Then
            Self.server_PaymentGateway = empty
        End If
        Self.serverPort_PaymentGateway = String(hashMap_l.get(PaymentGatewayData_S.jc().SERVERPORT.toString()))
        If Self.serverPort_PaymentGateway = Null Then
            Self.serverPort_PaymentGateway = empty
        End If
        Self.serverPath_PaymentGateway = String(hashMap_l.get(PaymentGatewayData_S.jc().SERVERPATH.toString()))
        If Self.serverPath_PaymentGateway = Null Then
            Self.serverPath_PaymentGateway = empty
        End If
        Self.userName_PaymentGateway = String(hashMap_l.get(UserData_S.jc().USERNAME))
        If Self.userName_PaymentGateway = Null Then
            Self.userName_PaymentGateway = empty
        End If
        Self.password_PaymentGateway = String(hashMap_l.get(UserData_S.jc().PASSWORD))
        If Self.password_PaymentGateway = Null Then
            Self.password_PaymentGateway = empty
        End If
        Self.timeout_PaymentGateway = String(hashMap_l.get(PaymentGatewayData_S.jc().TIMEOUT.toString()))
        If Self.timeout_PaymentGateway = Null Then
            Self.timeout_PaymentGateway = empty
        End If
        Self.proxyProtocol_PaymentGateway = String(hashMap_l.get(PaymentGatewayData_S.jc().PROXYPROTOCOL.toString()))
        If Self.proxyProtocol_PaymentGateway = Null Then
            Self.proxyProtocol_PaymentGateway = empty
        End If
        Self.proxyServer_PaymentGateway = String(hashMap_l.get(PaymentGatewayData_S.jc().PROXYSERVER.toString()))
        If Self.proxyServer_PaymentGateway = Null Then
            Self.proxyServer_PaymentGateway = empty
        End If
        Self.proxyPort_PaymentGateway = String(hashMap_l.get(PaymentGatewayData_S.jc().PROXYPORT.toString()))
        If Self.proxyPort_PaymentGateway = Null Then
            Self.proxyPort_PaymentGateway = empty
        End If
        Self.proxyPath_PaymentGateway = String(hashMap_l.get(PaymentGatewayData_S.jc().PROXYPATH.toString()))
        If Self.proxyPath_PaymentGateway = Null Then
            Self.proxyPath_PaymentGateway = empty
        End If
        Self.proxyUserName_PaymentGateway = String(hashMap_l.get(PaymentGatewayData_S.jc().PROXYUSERNAME.toString()))
        If Self.proxyUserName_PaymentGateway = Null Then
            Self.proxyUserName_PaymentGateway = empty
        End If
        Self.proxyPassword_PaymentGateway = String(hashMap_l.get(PaymentGatewayData_S.jc().PROXYPASSWORD.toString()))
        If Self.proxyPassword_PaymentGateway = Null Then
            Self.proxyPassword_PaymentGateway = empty
        End If
        Self.proxyTimeout_PaymentGateway = String(hashMap_l.get(PaymentGatewayData_S.jc().PROXYTIMEOUT.toString()))
        If Self.proxyTimeout_PaymentGateway = Null Then
            Self.proxyTimeout_PaymentGateway = empty
        End If
        Self.special1_PaymentGateway = String(hashMap_l.get(PaymentGatewayData_S.jc().SPECIAL1.toString()))
        If Self.special1_PaymentGateway = Null Then
            Self.special1_PaymentGateway = empty
        End If
        Self.special2_PaymentGateway = String(hashMap_l.get(PaymentGatewayData_S.jc().SPECIAL2.toString()))
        If Self.special2_PaymentGateway = Null Then
            Self.special2_PaymentGateway = empty
        End If
        Self.special3_PaymentGateway = String(hashMap_l.get(PaymentGatewayData_S.jc().SPECIAL3.toString()))
        If Self.special3_PaymentGateway = Null Then
            Self.special3_PaymentGateway = empty
        End If
        Self.special4_PaymentGateway = String(hashMap_l.get(PaymentGatewayData_S.jc().SPECIAL4.toString()))
        If Self.special4_PaymentGateway = Null Then
            Self.special4_PaymentGateway = empty
        End If
        Self.special5_PaymentGateway = String(hashMap_l.get(PaymentGatewayData_S.jc().SPECIAL5.toString()))
        If Self.special5_PaymentGateway = Null Then
            Self.special5_PaymentGateway = empty
        End If
        Self.special6_PaymentGateway = String(hashMap_l.get(PaymentGatewayData_S.jc().SPECIAL6.toString()))
        If Self.special6_PaymentGateway = Null Then
            Self.special6_PaymentGateway = empty
        End If
        Self.special7_PaymentGateway = String(hashMap_l.get(PaymentGatewayData_S.jc().SPECIAL7.toString()))
        If Self.special7_PaymentGateway = Null Then
            Self.special7_PaymentGateway = empty
        End If
        Self.special8_PaymentGateway = String(hashMap_l.get(PaymentGatewayData_S.jc().SPECIAL8.toString()))
        If Self.special8_PaymentGateway = Null Then
            Self.special8_PaymentGateway = empty
        End If
        Self.special9_PaymentGateway = String(hashMap_l.get(PaymentGatewayData_S.jc().SPECIAL9.toString()))
        If Self.special9_PaymentGateway = Null Then
            Self.special9_PaymentGateway = empty
        End If
        Self.lastModified_PaymentGateway = String(hashMap_l.get(EntryData_S.getInstance().LASTMODIFIED))
        If Self.lastModified_PaymentGateway = Null Then
            Self.lastModified_PaymentGateway = empty
        End If
        Self.timeEntered_PaymentGateway = String(hashMap_l.get(EntryData_S.getInstance().TIMECREATED))
        If Self.timeEntered_PaymentGateway = Null Then
            Self.timeEntered_PaymentGateway = empty
        End If
    End Method
    

    Method getStoreName:String()
        Return Self.storeName_PaymentGateway
    End Method
    

    Method getName:String()
        Return Self.name_PaymentGateway
    End Method
    

    Method getEnable:String()
        Return Self.enable_PaymentGateway
    End Method
    

    Method getPaymentMethod:String()
        Return Self.paymentMethod_PaymentGateway
    End Method
    

    Method getMode:String()
        Return Self.mode_PaymentGateway
    End Method
    

    Method getTestProtocol:String()
        Return Self.testProtocol_PaymentGateway
    End Method
    

    Method getTestServer:String()
        Return Self.testServer_PaymentGateway
    End Method
    

    Method getTestPort:String()
        Return Self.testPort_PaymentGateway
    End Method
    

    Method getTestPath:String()
        Return Self.testPath_PaymentGateway
    End Method
    

    Method getServerProtocol:String()
        Return Self.serverProtocol_PaymentGateway
    End Method
    

    Method getServer:String()
        Return Self.server_PaymentGateway
    End Method
    

    Method getServerPort:String()
        Return Self.serverPort_PaymentGateway
    End Method
    

    Method getServerPath:String()
        Return Self.serverPath_PaymentGateway
    End Method
    

    Method getUserName:String()
        Return Self.userName_PaymentGateway
    End Method
    

    Method getPassword:String()
        Return Self.password_PaymentGateway
    End Method
    

    Method getProxyProtocol:String()
        Return Self.proxyProtocol_PaymentGateway
    End Method
    

    Method getProxyServer:String()
        Return Self.proxyServer_PaymentGateway
    End Method
    

    Method getProxyPath:String()
        Return Self.proxyPath_PaymentGateway
    End Method
    

    Method getProxyPort:String()
        Return Self.proxyPort_PaymentGateway
    End Method
    

    Method getProxyUserName:String()
        Return Self.proxyUserName_PaymentGateway
    End Method
    

    Method getProxyPassword:String()
        Return Self.proxyPassword_PaymentGateway
    End Method
    

    Method getTimeout:String()
        Return Self.timeout_PaymentGateway
    End Method
    

    Method getProxyTimeout:String()
        Return Self.proxyTimeout_PaymentGateway
    End Method
    

    Method getSpecial1:String()
        Return Self.special1_PaymentGateway
    End Method
    

    Method getSpecial2:String()
        Return Self.special2_PaymentGateway
    End Method
    

    Method getSpecial3:String()
        Return Self.special3_PaymentGateway
    End Method
    

    Method getSpecial4:String()
        Return Self.special4_PaymentGateway
    End Method
    

    Method getSpecial5:String()
        Return Self.special5_PaymentGateway
    End Method
    

    Method getSpecial6:String()
        Return Self.special6_PaymentGateway
    End Method
    

    Method getSpecial7:String()
        Return Self.special7_PaymentGateway
    End Method
    

    Method getSpecial8:String()
        Return Self.special8_PaymentGateway
    End Method
    

    Method getSpecial9:String()
        Return Self.special9_PaymentGateway
    End Method
    

    Method getLastModified:String()
        Return Self.lastModified_PaymentGateway
    End Method
    

    Method getTimeEntered:String()
        Return Self.timeEntered_PaymentGateway
    End Method
    

    Method setEnable(value:String)
        Self.enable_PaymentGateway = value
    End Method
    

    Method setStoreName(value:String)
        Self.storeName_PaymentGateway = value
    End Method
    

    Method setName(value:String)
        Self.name_PaymentGateway = value
    End Method
    

    Method setPaymentMethod(value:String)
        Self.paymentMethod_PaymentGateway = value
    End Method
    

    Method setMode(value:String)
        Self.mode_PaymentGateway = value
    End Method
    

    Method setTestProtocol(value:String)
        Self.testProtocol_PaymentGateway = value
    End Method
    

    Method setTestServer(value:String)
        Self.testServer_PaymentGateway = value
    End Method
    

    Method setTestPort(value:String)
        Self.testPort_PaymentGateway = value
    End Method
    

    Method setTestPath(value:String)
        Self.testPath_PaymentGateway = value
    End Method
    

    Method setServerProtocol(value:String)
        Self.serverProtocol_PaymentGateway = value
    End Method
    

    Method setServer(value:String)
        Self.server_PaymentGateway = value
    End Method
    

    Method setServerPort(value:String)
        Self.serverPort_PaymentGateway = value
    End Method
    

    Method setServerPath(value:String)
        Self.serverPath_PaymentGateway = value
    End Method
    

    Method setTimeout(value:String)
        Self.timeout_PaymentGateway = value
    End Method
    

    Method setUserName(value:String)
        Self.userName_PaymentGateway = value
    End Method
    

    Method setPassword(value:String)
        Self.password_PaymentGateway = value
    End Method
    

    Method setProxyProtocol(value:String)
        Self.proxyProtocol_PaymentGateway = value
    End Method
    

    Method setProxyServer(value:String)
        Self.proxyServer_PaymentGateway = value
    End Method
    

    Method setProxyPort(value:String)
        Self.proxyPort_PaymentGateway = value
    End Method
    

    Method setProxyPath(value:String)
        Self.proxyPath_PaymentGateway = value
    End Method
    

    Method setProxyUserName(value:String)
        Self.proxyUserName_PaymentGateway = value
    End Method
    

    Method setProxyPassword(value:String)
        Self.proxyPassword_PaymentGateway = value
    End Method
    

    Method setProxyTimeout(value:String)
        Self.proxyTimeout_PaymentGateway = value
    End Method
    

    Method setSpecial1(value:String)
        Self.special1_PaymentGateway = value
    End Method
    

    Method setSpecial2(value:String)
        Self.special2_PaymentGateway = value
    End Method
    

    Method setSpecial3(value:String)
        Self.special3_PaymentGateway = value
    End Method
    

    Method setSpecial4(value:String)
        Self.special4_PaymentGateway = value
    End Method
    

    Method setSpecial5(value:String)
        Self.special5_PaymentGateway = value
    End Method
    

    Method setSpecial6(value:String)
        Self.special6_PaymentGateway = value
    End Method
    

    Method setSpecial7(value:String)
        Self.special7_PaymentGateway = value
    End Method
    

    Method setSpecial8(value:String)
        Self.special8_PaymentGateway = value
    End Method
    

    Method setSpecial9(value:String)
        Self.special9_PaymentGateway = value
    End Method
    

    Method setLastModified(value:String)
        Self.lastModified_PaymentGateway = value
    End Method
    

    Method setTimeEntered(value:String)
        Self.timeEntered_PaymentGateway = value
    End Method
    

    Method toHashMap:HashMap()
        Return Self.toHashMap(True)
    End Method
    

    Method toHashMap:HashMap(isEncrypted:Int)
        Local paymentGatewayHashMap:HashMap = StdUtil_S.getInstance().createHashMap()
        paymentGatewayHashMap.put(EntryData_S.getInstance().ENABLE, Self.enable_PaymentGateway)
        paymentGatewayHashMap.put(StoreFrontData_S.getInstance().NAME.toString(), Self.storeName_PaymentGateway)
        paymentGatewayHashMap.put(PaymentGatewayData_S.jc().NAME.toString(), Self.getName())
        paymentGatewayHashMap.put(PaymentData_S.jc().METHOD_, Self.paymentMethod_PaymentGateway)
        paymentGatewayHashMap.put(PaymentGatewayData_S.jc().MODE.toString(), Self.mode_PaymentGateway)
        paymentGatewayHashMap.put(PaymentGatewayData_S.jc().TESTPROTOCOL.toString(), Self.testProtocol_PaymentGateway)
        paymentGatewayHashMap.put(PaymentGatewayData_S.jc().TESTSERVER.toString(), Self.testServer_PaymentGateway)
        paymentGatewayHashMap.put(PaymentGatewayData_S.jc().TESTPORT.toString(), Self.testPort_PaymentGateway)
        paymentGatewayHashMap.put(PaymentGatewayData_S.jc().TESTPATH.toString(), Self.testPath_PaymentGateway)
        paymentGatewayHashMap.put(PaymentGatewayData_S.jc().SERVERPROTOCOL.toString(), Self.serverProtocol_PaymentGateway)
        paymentGatewayHashMap.put(PaymentGatewayData_S.jc().SERVER.toString(), Self.server_PaymentGateway)
        paymentGatewayHashMap.put(PaymentGatewayData_S.jc().SERVERPORT.toString(), Self.serverPort_PaymentGateway)
        paymentGatewayHashMap.put(PaymentGatewayData_S.jc().SERVERPATH.toString(), Self.serverPath_PaymentGateway)
        If isEncrypted Then
            Local superCrypt_l:SuperCrypt = New SuperCrypt.jinit_SuperCrypt(PaymentGatewayData_S.jc().CRYPTNUM)
            paymentGatewayHashMap.put(UserData_S.jc().USERNAME, superCrypt_l.encrypt(Self.userName_PaymentGateway))
            paymentGatewayHashMap.put(UserData_S.jc().PASSWORD, superCrypt_l.encrypt(Self.password_PaymentGateway))
        Else
            paymentGatewayHashMap.put(UserData_S.jc().USERNAME, Self.userName_PaymentGateway)
            paymentGatewayHashMap.put(UserData_S.jc().PASSWORD, Self.password_PaymentGateway)
        End If
        paymentGatewayHashMap.put(PaymentGatewayData_S.jc().TIMEOUT.toString(), Self.timeout_PaymentGateway)
        paymentGatewayHashMap.put(PaymentGatewayData_S.jc().PROXYPROTOCOL.toString(), Self.proxyProtocol_PaymentGateway)
        paymentGatewayHashMap.put(PaymentGatewayData_S.jc().PROXYSERVER.toString(), Self.proxyServer_PaymentGateway)
        paymentGatewayHashMap.put(PaymentGatewayData_S.jc().PROXYPORT.toString(), Self.proxyPort_PaymentGateway)
        paymentGatewayHashMap.put(PaymentGatewayData_S.jc().PROXYPATH.toString(), Self.proxyPath_PaymentGateway)
        paymentGatewayHashMap.put(PaymentGatewayData_S.jc().PROXYUSERNAME.toString(), Self.proxyUserName_PaymentGateway)
        paymentGatewayHashMap.put(PaymentGatewayData_S.jc().PROXYPASSWORD.toString(), Self.proxyPassword_PaymentGateway)
        paymentGatewayHashMap.put(PaymentGatewayData_S.jc().PROXYTIMEOUT.toString(), Self.proxyTimeout_PaymentGateway)
        If isEncrypted Then
            Local superCrypt_l:SuperCrypt = New SuperCrypt.jinit_SuperCrypt(PaymentGatewayData_S.jc().CRYPTNUM)
            paymentGatewayHashMap.put(PaymentGatewayData_S.jc().SPECIAL1.toString(), superCrypt_l.encrypt(Self.special1_PaymentGateway))
            paymentGatewayHashMap.put(PaymentGatewayData_S.jc().SPECIAL2.toString(), superCrypt_l.encrypt(Self.special2_PaymentGateway))
            paymentGatewayHashMap.put(PaymentGatewayData_S.jc().SPECIAL3.toString(), superCrypt_l.encrypt(Self.special3_PaymentGateway))
            paymentGatewayHashMap.put(PaymentGatewayData_S.jc().SPECIAL4.toString(), superCrypt_l.encrypt(Self.special4_PaymentGateway))
            paymentGatewayHashMap.put(PaymentGatewayData_S.jc().SPECIAL5.toString(), superCrypt_l.encrypt(Self.special5_PaymentGateway))
            paymentGatewayHashMap.put(PaymentGatewayData_S.jc().SPECIAL6.toString(), superCrypt_l.encrypt(Self.special6_PaymentGateway))
            paymentGatewayHashMap.put(PaymentGatewayData_S.jc().SPECIAL7.toString(), superCrypt_l.encrypt(Self.special7_PaymentGateway))
            paymentGatewayHashMap.put(PaymentGatewayData_S.jc().SPECIAL8.toString(), superCrypt_l.encrypt(Self.special8_PaymentGateway))
        Else
            paymentGatewayHashMap.put(PaymentGatewayData_S.jc().SPECIAL1.toString(), Self.special1_PaymentGateway)
            paymentGatewayHashMap.put(PaymentGatewayData_S.jc().SPECIAL2.toString(), Self.special2_PaymentGateway)
            paymentGatewayHashMap.put(PaymentGatewayData_S.jc().SPECIAL3.toString(), Self.special3_PaymentGateway)
            paymentGatewayHashMap.put(PaymentGatewayData_S.jc().SPECIAL4.toString(), Self.special4_PaymentGateway)
            paymentGatewayHashMap.put(PaymentGatewayData_S.jc().SPECIAL5.toString(), Self.special5_PaymentGateway)
            paymentGatewayHashMap.put(PaymentGatewayData_S.jc().SPECIAL6.toString(), Self.special6_PaymentGateway)
            paymentGatewayHashMap.put(PaymentGatewayData_S.jc().SPECIAL7.toString(), Self.special7_PaymentGateway)
            paymentGatewayHashMap.put(PaymentGatewayData_S.jc().SPECIAL8.toString(), Self.special8_PaymentGateway)
            paymentGatewayHashMap.put(PaymentGatewayData_S.jc().SPECIAL9.toString(), Self.special9_PaymentGateway)
        End If
        paymentGatewayHashMap.put(EntryData_S.getInstance().LASTMODIFIED, Self.lastModified_PaymentGateway)
        Return paymentGatewayHashMap
    End Method
    

    Method toVector:BasicArrayList()
        Return Self.toVector(True)
    End Method
    

    Method toVector:BasicArrayList(isEncrypted:Int)
        Local updateVector:BasicArrayList = New BasicArrayListD.jinit_BasicArrayListD()
        updateVector.add(Self.enable_PaymentGateway)
        updateVector.add(Self.storeName_PaymentGateway)
        updateVector.add(Self.getName())
        updateVector.add(Self.paymentMethod_PaymentGateway)
        updateVector.add(Self.mode_PaymentGateway)
        updateVector.add(Self.testProtocol_PaymentGateway)
        updateVector.add(Self.testServer_PaymentGateway)
        updateVector.add(Self.testPort_PaymentGateway)
        updateVector.add(Self.testPath_PaymentGateway)
        updateVector.add(Self.serverProtocol_PaymentGateway)
        updateVector.add(Self.server_PaymentGateway)
        updateVector.add(Self.serverPort_PaymentGateway)
        updateVector.add(Self.serverPath_PaymentGateway)
        If isEncrypted Then
            Local superCrypt_l:SuperCrypt = New SuperCrypt.jinit_SuperCrypt(PaymentGatewayData_S.jc().CRYPTNUM)
            updateVector.add(superCrypt_l.encrypt(Self.userName_PaymentGateway))
            updateVector.add(superCrypt_l.encrypt(Self.password_PaymentGateway))
        Else
            updateVector.add(Self.userName_PaymentGateway)
            updateVector.add(Self.password_PaymentGateway)
        End If
        updateVector.add(Self.timeout_PaymentGateway)
        updateVector.add(Self.proxyProtocol_PaymentGateway)
        updateVector.add(Self.proxyServer_PaymentGateway)
        updateVector.add(Self.proxyPort_PaymentGateway)
        updateVector.add(Self.proxyPath_PaymentGateway)
        updateVector.add(Self.proxyUserName_PaymentGateway)
        updateVector.add(Self.proxyPassword_PaymentGateway)
        updateVector.add(Self.proxyTimeout_PaymentGateway)
        If isEncrypted Then
            Local superCrypt_l:SuperCrypt = New SuperCrypt.jinit_SuperCrypt(PaymentGatewayData_S.jc().CRYPTNUM)
            updateVector.add(superCrypt_l.encrypt(Self.special1_PaymentGateway))
            updateVector.add(superCrypt_l.encrypt(Self.special2_PaymentGateway))
            updateVector.add(superCrypt_l.encrypt(Self.special3_PaymentGateway))
            updateVector.add(superCrypt_l.encrypt(Self.special4_PaymentGateway))
            updateVector.add(superCrypt_l.encrypt(Self.special5_PaymentGateway))
            updateVector.add(superCrypt_l.encrypt(Self.special6_PaymentGateway))
            updateVector.add(superCrypt_l.encrypt(Self.special7_PaymentGateway))
            updateVector.add(superCrypt_l.encrypt(Self.special8_PaymentGateway))
            updateVector.add(superCrypt_l.encrypt(Self.special9_PaymentGateway))
        Else
            updateVector.add(Self.special1_PaymentGateway)
            updateVector.add(Self.special2_PaymentGateway)
            updateVector.add(Self.special3_PaymentGateway)
            updateVector.add(Self.special4_PaymentGateway)
            updateVector.add(Self.special5_PaymentGateway)
            updateVector.add(Self.special6_PaymentGateway)
            updateVector.add(Self.special7_PaymentGateway)
            updateVector.add(Self.special8_PaymentGateway)
            updateVector.add(Self.special9_PaymentGateway)
        End If
        Return updateVector
    End Method
    

    Method getKey:Object()
        Return New PaymentGatewayPrimaryKey.jinit_PaymentGatewayPrimaryKey(Self.getStoreName(), Self.getName())
    End Method
End Type

Type PaymentGateway_S
    Global jinst:PaymentGateway_S

    Function jc:PaymentGateway_S()
        If jinst = Null Then
            jinst = New PaymentGateway_S
            jinst.jclinit()
        End If
        Return jinst
    End Function

    Method jclinit()
    End Method
End Type


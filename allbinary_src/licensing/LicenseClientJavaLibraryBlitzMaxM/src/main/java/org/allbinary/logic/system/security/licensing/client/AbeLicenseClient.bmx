' Generated Code Do Not Modify
' package org.allbinary.logic.system.security.licensing.client
' juses LogUtil CommonStrings XmlRpcAbeLicenseRetrievalClient XmlRpcAbeClient AbeLicenseInterface BasicArrayList StringValidationUtil LicenseInitInfoUtil LicenseInitInfo Exception AbeClientInformationInterface

Type AbeLicenseClient Extends JObject
    Field logUtil_t:LogUtil
    Field commonStrings_AbeLicenseClient_t:CommonStrings
    Field MINSERVERS_AbeLicenseClient:Int

    ' Java field initializers and instance blocks run after the super constructor
    Method jfields_AbeLicenseClient()
        Self.logUtil_t = LogUtil_S.getInstance()
        Self.commonStrings_AbeLicenseClient_t = CommonStrings_S.getInstance()
        Self.MINSERVERS_AbeLicenseClient = 3
    End Method
    

    Method jinit_AbeLicenseClient:AbeLicenseClient()
        Self.jfields_AbeLicenseClient()
        Return Self
    End Method
    

    Method get:AbeLicenseInterface(abeClientInformation:AbeClientInformationInterface)
        Try
            Self.logUtil_t.putF(Self.commonStrings_AbeLicenseClient_t.START, Self, Self.commonStrings_AbeLicenseClient_t.GET)
            Local xmlRpcAbeLicenseClient:XmlRpcAbeClient = New XmlRpcAbeLicenseRetrievalClient.jinit_XmlRpcAbeLicenseRetrievalClient(abeClientInformation)
            Local abeLicenseInterface_l:AbeLicenseInterface = AbeLicenseInterface(xmlRpcAbeLicenseClient.get(Null))
            Local licenseId:String = abeLicenseInterface_l.getLicenseId()
            Local servers:BasicArrayList = abeLicenseInterface_l.getServers()
            Local isNewLicenseId:Int = False
            Local isBetterServerList:Int = False
            Local stringValidationUtil_l:StringValidationUtil = StringValidationUtil_S.getInstance()
            If stringValidationUtil_l.isEmpty(abeClientInformation.getLicenseId()) And (Not abeClientInformation.isSameId(licenseId)) Then
                isNewLicenseId = True
            End If
            If (servers.size() >= Self.MINSERVERS_AbeLicenseClient) And abeClientInformation.isLargerOrDifferentServerList(servers) Then
                isBetterServerList = True
            End If
            If isBetterServerList Or isNewLicenseId Then
                Local initInfo:LicenseInitInfo = LicenseInitInfoUtil_S.getInstance().read()
                initInfo.setLicenseId(licenseId)
                initInfo.setServerList(servers)
                LicenseInitInfoUtil_S.getInstance().write(initInfo)
                abeClientInformation.init()
            End If
            Self.logUtil_t.putF(Self.commonStrings_AbeLicenseClient_t.END_, Self, Self.commonStrings_AbeLicenseClient_t.GET)
            Return abeLicenseInterface_l
        Catch e:Exception
            Throw e
        End Try
        Return Null
    End Method
End Type

Type AbeLicenseClient_S
    Global jinst:AbeLicenseClient_S

    Function jc:AbeLicenseClient_S()
        If jinst = Null Then
            jinst = New AbeLicenseClient_S
            jinst.jclinit()
        End If
        Return jinst
    End Function

    Method jclinit()
    End Method
End Type


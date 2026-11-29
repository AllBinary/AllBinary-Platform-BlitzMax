' Generated Code Do Not Modify
' package org.allbinary.logic.system.security.licensing.registration
' juses XmlRpcAbeClient LogUtil AbeClientInformationInterface StringMaker CommonLabels BasicArrayListD BasicArrayList XmlRpcClient StringUtil ABHashtable ExceptionUtil Exception IOException XmlRpcException CryptInterface

Type XmlRpcRemoteLicenseRegistrationClient Extends XmlRpcAbeClient
    ' logUtil is the field of XmlRpcAbeClient
    Field PAGE_XmlRpcRemoteLicenseRegistrationClient:String

    ' Java field initializers and instance blocks run after the super constructor
    Method jfields_XmlRpcRemoteLicenseRegistrationClient()
        Self.logUtil_t = LogUtil_S.getInstance()
        Self.PAGE_XmlRpcRemoteLicenseRegistrationClient = "licenseregistrationserverssl.php"
    End Method
    

    Method jinit_XmlRpcRemoteLicenseRegistrationClient:XmlRpcRemoteLicenseRegistrationClient(clientInfo:AbeClientInformationInterface)
        Self.jinit_XmlRpcAbeClient(clientInfo, "LicenseRegistrationServer.process")
        Self.jfields_XmlRpcRemoteLicenseRegistrationClient()
        Self.setServer(0)
        Return Self
    End Method
    

    Method get:Object(anyType:Object, cryptInterface_l:CryptInterface)
        Try
            Local server:String = Self.getClientInfo().getLicenseServer(Self.getServer())
            Local stringBuffer:StringMaker = New StringMaker.jinit_StringMaker()
            stringBuffer.append(Self.TRYING)
            stringBuffer.appendint(Self.getServer())
            stringBuffer.append(Self.SEP)
            stringBuffer.append(server)
            Self.logUtil_t.putF(CommonLabels_S.getInstance().START_LABEL + stringBuffer.toString(), Self, Self.commonStrings_t.GET)
            Local param:BasicArrayList = New BasicArrayListD.jinit_BasicArrayListD()
            Local serverUrl:String = Self.getClientInfo().getLicenseServer(Self.getServer())
            Local index:Int = JR.lastIndexOf(serverUrl, "/")
            serverUrl = (serverUrl)[0..index + 1] + Self.PAGE_XmlRpcRemoteLicenseRegistrationClient
            Local xmlRpcClient_l:XmlRpcClient = New XmlRpcClient.jinit_XmlRpcClient(serverUrl)
            Self.setClient(xmlRpcClient_l)
            xmlRpcClient_l.setBasicAuthentication(StringUtil_S.getInstance().EMPTY_STRING, StringUtil_S.getInstance().EMPTY_STRING)
            Local hashtable:ABHashtable = ABHashtable(anyType)
            Self.logUtil_t.putF(JR.str(Self.CLIENT_INFO) + hashtable.toString(), Self, Self.commonStrings_t.GET)
            param.add(hashtable)
            Local result:Object = xmlRpcClient_l.executeWithCrypt(Self.getRemoteMethod(), param, cryptInterface_l)
            Self.logUtil_t.putF(JR.str(Self.RESULT) + result.toString(), Self, Self.commonStrings_t.GET)
            XmlRpcAbeClient_S.jc().isOnline = True
            Return result
        Catch e:IOException
            Self.logUtil_t.putF(JR.str(Self.TRYING_OTHER_SERVERS) + ExceptionUtil_S.getInstance().getStackTrace(e), Self, Self.commonStrings_t.GET)
            If (Not (e.getMessage()).StartsWith(Self.HOST_NOT_RESOLVED)) Then
                Return Self.tryAnother(anyType)
            Else
                Throw New Exception.jinit_Exception(Self.HOST_NOT_RESOLVED_MSG)
            End If
        Catch e:XmlRpcException
            Self.logUtil_t.put(Self.SERVER_REPORTED_ERROR, Self, Self.commonStrings_t.GET, e)
            Return Self.tryAnother(anyType)
        Catch e:Exception
            Self.logUtil_t.put(Self.UNKNOWN_ERROR, Self, Self.commonStrings_t.GET, e)
            Return Self.tryAnother(anyType)
        End Try
        Return Null
    End Method
End Type

Type XmlRpcRemoteLicenseRegistrationClient_S
    Global jinst:XmlRpcRemoteLicenseRegistrationClient_S

    Function jc:XmlRpcRemoteLicenseRegistrationClient_S()
        If jinst = Null Then
            jinst = New XmlRpcRemoteLicenseRegistrationClient_S
            jinst.jclinit()
        End If
        Return jinst
    End Function

    Method jclinit()
    End Method
End Type


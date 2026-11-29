' Generated Code Do Not Modify
' package org.allbinary.logic.system.security.licensing.client
' juses XmlRpcAbeClient LogUtil AbeClientInformationInterface StringMaker CommonLabels BasicArrayListD BasicArrayList XmlRpcClient StringUtil ABHashtable AbeClientLicense AbeLicenseInterface ExceptionUtil Exception IOException XmlRpcException CryptInterface

Type XmlRpcAbeLicenseRetrievalClient Extends XmlRpcAbeClient
    ' logUtil is the field of XmlRpcAbeClient

    ' Java field initializers and instance blocks run after the super constructor
    Method jfields_XmlRpcAbeLicenseRetrievalClient()
        Self.logUtil_t = LogUtil_S.getInstance()
    End Method
    

    Method jinit_XmlRpcAbeLicenseRetrievalClient:XmlRpcAbeLicenseRetrievalClient(clientInfo:AbeClientInformationInterface)
        Self.jinit_XmlRpcAbeClient(clientInfo, "LicServ.getLicense")
        Self.jfields_XmlRpcAbeLicenseRetrievalClient()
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
            Local xmlRpcClient_l:XmlRpcClient = New XmlRpcClient.jinit_XmlRpcClient(server)
            Self.setClient(xmlRpcClient_l)
            xmlRpcClient_l.setBasicAuthentication(StringUtil_S.getInstance().EMPTY_STRING, StringUtil_S.getInstance().EMPTY_STRING)
            Local hashtable:ABHashtable = Self.getClientInfo().toHashtable()
            Self.logUtil_t.putF(JR.str(Self.CLIENT_INFO) + hashtable.toString(), Self, Self.commonStrings_t.GET)
            param.add(hashtable)
            Local result:Object = xmlRpcClient_l.executeWithCrypt(Self.getRemoteMethod(), param, cryptInterface_l)
            Self.logUtil_t.putF(JR.str(Self.RESULT) + result.toString(), Self, Self.commonStrings_t.GET)
            Local resultHashtable:ABHashtable = ABHashtable(result)
            If (Not AbeClientLicense_S.hasRequiredKeys(resultHashtable)) Then
                Self.logUtil_t.putF(Self.INVALID, Self, Self.commonStrings_t.GET)
                Return Self.tryAnother(anyType)
            End If
            Local abeLicenseInterface_l:AbeLicenseInterface = New AbeClientLicense.jinit_AbeClientLicense(resultHashtable)
            Self.logUtil_t.putF(Self.commonStrings_t.END_ + stringBuffer.toString(), Self, Self.commonStrings_t.GET)
            XmlRpcAbeClient_S.jc().isOnline = True
            Return abeLicenseInterface_l
        Catch e:IOException
            Self.logUtil_t.put(Self.EXCEPTION_IN_CLIENT, Self, Self.commonStrings_t.GET, e)
            Self.logUtil_t.putF(JR.str(Self.TRYING_OTHER_SERVERS) + ExceptionUtil_S.getInstance().getStackTrace(e), Self, Self.commonStrings_t.GET)
            If (Not (e.getMessage()).StartsWith(Self.HOST_NOT_RESOLVED)) Then
                Return Self.tryAnother(anyType)
            Else
                XmlRpcAbeClient_S.jc().isOnline = False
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

Type XmlRpcAbeLicenseRetrievalClient_S
    Global jinst:XmlRpcAbeLicenseRetrievalClient_S

    Function jc:XmlRpcAbeLicenseRetrievalClient_S()
        If jinst = Null Then
            jinst = New XmlRpcAbeLicenseRetrievalClient_S
            jinst.jclinit()
        End If
        Return jinst
    End Function

    Method jclinit()
    End Method
End Type


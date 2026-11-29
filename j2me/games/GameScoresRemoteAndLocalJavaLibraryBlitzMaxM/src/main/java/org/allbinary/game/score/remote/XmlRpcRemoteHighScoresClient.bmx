' Generated Code Do Not Modify
' package org.allbinary.game.score.remote
' juses XmlRpcAbeClient LogUtil AbeClientInformationInterface BasicArrayListD BasicArrayList StringMaker XmlRpcClient StringUtil ABHashtable ExceptionUtil Exception IOException XmlRpcException CryptInterface

Type XmlRpcRemoteHighScoresClient Extends XmlRpcAbeClient
    ' logUtil is the field of XmlRpcAbeClient
    Field page_XmlRpcRemoteHighScoresClient:String

    ' Java field initializers and instance blocks run after the super constructor
    Method jfields_XmlRpcRemoteHighScoresClient()
        Self.logUtil_t = LogUtil_S.getInstance()
    End Method
    

    Method jinit_XmlRpcRemoteHighScoresClient:XmlRpcRemoteHighScoresClient(clientInfo:AbeClientInformationInterface, page:String, remoteMethod:String)
        Self.jinit_XmlRpcAbeClient(clientInfo, remoteMethod)
        Self.jfields_XmlRpcRemoteHighScoresClient()
        Self.page_XmlRpcRemoteHighScoresClient = page
        Self.setServer(0)
        Return Self
    End Method
    

    Method get:Object(anyType:Object, cryptInterface_l:CryptInterface)
        Try
            Local param:BasicArrayList = New BasicArrayListD.jinit_BasicArrayListD()
            Local serverUrl:String = Self.getClientInfo().getLicenseServer(Self.getServer())
            Local index:Int = JR.lastIndexOf(serverUrl, Chr(Asc("/")))
            serverUrl = (serverUrl)[0..index + 1] + Self.page_XmlRpcRemoteHighScoresClient
            Local stringBuffer:StringMaker = New StringMaker.jinit_StringMaker()
            stringBuffer.append(Self.TRYING)
            stringBuffer.appendint(Self.getServer())
            stringBuffer.append(Self.SEP)
            stringBuffer.append(serverUrl)
            Self.logUtil_t.putF(stringBuffer.toString(), Self, Self.commonStrings_t.GET)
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
            Self.logUtil_t.put(JR.str(Self.TRYING_OTHER_SERVERS) + ExceptionUtil_S.getInstance().getStackTrace(e), Self, Self.commonStrings_t.GET, e)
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

Type XmlRpcRemoteHighScoresClient_S
    Global jinst:XmlRpcRemoteHighScoresClient_S

    Function jc:XmlRpcRemoteHighScoresClient_S()
        If jinst = Null Then
            jinst = New XmlRpcRemoteHighScoresClient_S
            jinst.jclinit()
        End If
        Return jinst
    End Function

    Method jclinit()
    End Method
End Type


' Generated Code Do Not Modify
' package org.allbinary.logic.communication.xmlrpc
' juses LogUtil CommonStrings AbeClientInformationInterface NullXmlRpcHandler XmlRpcHandler CommonLabels CommonSeps MyRandomFactory StringMaker ForcedLogUtil NullUtil Exception XmlRpcClient

Type XmlRpcAbeClient Extends JObject
    Field logUtil_t:LogUtil
    Field commonStrings_t:CommonStrings
    Field remoteMethod_XmlRpcAbeClient:String
    Field clientInfo_XmlRpcAbeClient:AbeClientInformationInterface
    Field client_XmlRpcAbeClient:XmlRpcHandler
    Field server_XmlRpcAbeClient:Int
    Field start_XmlRpcAbeClient:Int
    Field maxServers_XmlRpcAbeClient:Int
    Field isDone_XmlRpcAbeClient:Int
    Field START_SERVER_XmlRpcAbeClient:String
    Field TRYING:String
    Field SEP:String
    Field CLIENT_INFO:String
    Field RESULT:String
    Field INVALID:String
    Field EXCEPTION_IN_CLIENT:String
    Field SERVER_REPORTED_ERROR:String
    Field UNKNOWN_ERROR:String
    Field TRYING_OTHER_SERVERS:String
    Field HOST_NOT_RESOLVED_MSG:String
    Field HOST_NOT_RESOLVED:String
    Field myRandomFactory_XmlRpcAbeClient_t:MyRandomFactory

    ' Java field initializers and instance blocks run after the super constructor
    Method jfields_XmlRpcAbeClient()
        Self.logUtil_t = LogUtil_S.getInstance()
        Self.commonStrings_t = CommonStrings_S.getInstance()
        Self.client_XmlRpcAbeClient = NullXmlRpcHandler_S.jc().NULL_XML_RPC_HANDLER
        Self.START_SERVER_XmlRpcAbeClient = "Start With Server #"
        Self.TRYING = "Trying Server #"
        Self.SEP = CommonLabels_S.getInstance().COLON_SEP
        Self.CLIENT_INFO = "Client Info: ~n"
        Self.RESULT = CommonLabels_S.getInstance().RESULT_ + CommonSeps_S.getInstance().NEW_LINE
        Self.INVALID = "License data is Invalid Trying Other Servers"
        Self.EXCEPTION_IN_CLIENT = "Exception in client"
        Self.SERVER_REPORTED_ERROR = "Server reported error"
        Self.UNKNOWN_ERROR = "Unknown License Retrieval Failure"
        Self.TRYING_OTHER_SERVERS = "IOException Trying Other Servers"
        Self.HOST_NOT_RESOLVED_MSG = "Not Trying Again Since Host Unresolved"
        Self.HOST_NOT_RESOLVED = "Host is unresolved"
        Self.myRandomFactory_XmlRpcAbeClient_t = MyRandomFactory_S.getInstance()
    End Method
    

    Method jinit_XmlRpcAbeClient:XmlRpcAbeClient(clientInfo:AbeClientInformationInterface, remoteMethod:String)
        Self.jfields_XmlRpcAbeClient()
        Self.remoteMethod_XmlRpcAbeClient = remoteMethod
        Self.clientInfo_XmlRpcAbeClient = clientInfo
        If clientInfo.getNumberOfLicenseServers() > 1 Then
            Self.maxServers_XmlRpcAbeClient = clientInfo.getNumberOfLicenseServers() - 2
            Self.start_XmlRpcAbeClient = Self.myRandomFactory_XmlRpcAbeClient_t.getAbsoluteNextInt(Self.maxServers_XmlRpcAbeClient) + 1
        ElseIf clientInfo.getNumberOfLicenseServers() = 1 Then
            Self.maxServers_XmlRpcAbeClient = 0
            Self.start_XmlRpcAbeClient = 0
        End If
        Self.isDone_XmlRpcAbeClient = False
        Self.server_XmlRpcAbeClient = Self.start_XmlRpcAbeClient
        Local stringBuffer:StringMaker = New StringMaker.jinit_StringMaker()
        stringBuffer.append(Self.START_SERVER_XmlRpcAbeClient)
        stringBuffer.appendint(Self.getServer())
        stringBuffer.append(Self.SEP)
        stringBuffer.append(clientInfo.getLicenseServer(Self.getServer()))
        Self.logUtil_t.putF(stringBuffer.toString(), Self, Self.commonStrings_t.CONSTRUCTOR)
        Return Self
    End Method
    

    Method get:Object(anyType:Object)
        ForcedLogUtil_S.log(Self.commonStrings_t.NOT_IMPLEMENTED, Self)
        Return NullUtil_S.getInstance().NULL_OBJECT
    End Method
    

    Method tryAnother:Object(anyType:Object)
        If Self.getServer() < Self.getMaxServers() Then
            Self.setServer(Self.getServer() + 1)
        Else
            Self.setServer(0)
        End If
        If (Self.getServer() <> Self.getStart()) And (Not Self.isIsDone()) Then
            Return Self.get(anyType)
        Else
            Self.setIsDone(True)
        End If
        Throw New Exception.jinit_Exception("Tried All Servers But Still Failed")
    End Method
    

    Method getClientInfo:AbeClientInformationInterface()
        Return Self.clientInfo_XmlRpcAbeClient
    End Method
    

    Method getClient:XmlRpcHandler()
        Return Self.client_XmlRpcAbeClient
    End Method
    

    Method setClient(client:XmlRpcClient)
        Self.client_XmlRpcAbeClient = client
    End Method
    

    Method getServer:Int()
        Return Self.server_XmlRpcAbeClient
    End Method
    

    Method setServer(server:Int)
        Self.server_XmlRpcAbeClient = server
    End Method
    

    Method getStart:Int()
        Return Self.start_XmlRpcAbeClient
    End Method
    

    Method setStart(start:Int)
        Self.start_XmlRpcAbeClient = start
    End Method
    

    Method getMaxServers:Int()
        Return Self.maxServers_XmlRpcAbeClient
    End Method
    

    Method setMaxServers(maxServers:Int)
        Self.maxServers_XmlRpcAbeClient = maxServers
    End Method
    

    Method isIsDone:Int()
        Return Self.isDone_XmlRpcAbeClient
    End Method
    

    Method setIsDone(isDone:Int)
        Self.isDone_XmlRpcAbeClient = isDone
    End Method
    

    Method getRemoteMethod:String()
        Return Self.remoteMethod_XmlRpcAbeClient
    End Method
End Type

Type XmlRpcAbeClient_S
    Global jinst:XmlRpcAbeClient_S
    Field isOnline:Int

    Function jc:XmlRpcAbeClient_S()
        If jinst = Null Then
            jinst = New XmlRpcAbeClient_S
            jinst.jclinit()
        End If
        Return jinst
    End Function

    Method jclinit()
        Self.isOnline = True
    End Method
End Type


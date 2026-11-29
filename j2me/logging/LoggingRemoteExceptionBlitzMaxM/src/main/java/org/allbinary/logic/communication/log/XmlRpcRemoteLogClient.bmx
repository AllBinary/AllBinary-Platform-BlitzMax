' Generated Code Do Not Modify
' package org.allbinary.logic.communication.log
' juses XmlRpcAbeClient NoCrypt AbeClientInformationInterface BasicArrayListD BasicArrayList XmlRpcClient StringUtil ABHashtable JSystem CommonLabels CommonSeps Exception IOException XmlRpcException

Type XmlRpcRemoteLogClient Extends XmlRpcAbeClient
    Field noCrypt_XmlRpcRemoteLogClient_t:NoCrypt

    ' Java field initializers and instance blocks run after the super constructor
    Method jfields_XmlRpcRemoteLogClient()
        Self.noCrypt_XmlRpcRemoteLogClient_t = New NoCrypt.jinit_NoCrypt()
    End Method
    

    Method jinit_XmlRpcRemoteLogClient:XmlRpcRemoteLogClient(clientInfo:AbeClientInformationInterface)
        Self.jinit_XmlRpcAbeClient(clientInfo, "SSLLogServ.logUtil")
        Self.jfields_XmlRpcRemoteLogClient()
        Return Self
    End Method
    

    Method get:Object(anyType:Object)
        Try
            Local param:BasicArrayList = New BasicArrayListD.jinit_BasicArrayListD()
            Local serverUrl:String = Self.getClientInfo().getLicenseServer(Self.getServer())
            Local index:Int = JR.lastIndexOf(serverUrl, "/")
            serverUrl = (serverUrl)[0..index + 1] + "logservssl.php"
            Local xmlRpcClient_l:XmlRpcClient = New XmlRpcClient.jinit_XmlRpcClient(serverUrl)
            Self.setClient(xmlRpcClient_l)
            xmlRpcClient_l.setBasicAuthentication(StringUtil_S.getInstance().EMPTY_STRING, StringUtil_S.getInstance().EMPTY_STRING)
            Local hashtable:ABHashtable = ABHashtable(anyType)
            param.add(hashtable)
            Local result:Object = xmlRpcClient_l.executeWithCrypt(Self.getRemoteMethod(), param, Self.noCrypt_XmlRpcRemoteLogClient_t)
            JR.out_println((CommonLabels_S.getInstance().RESULT_ + CommonSeps_S.getInstance().NEW_LINE) + result.toString())
            Return result
        Catch e:IOException
            JR.out_println("IOException Trying Other Servers")
            If (Not (e.getMessage()).StartsWith(Self.HOST_NOT_RESOLVED)) Then
                Return Self.tryAnother(anyType)
            Else
                Throw New Exception.jinit_Exception(Self.HOST_NOT_RESOLVED_MSG)
            End If
        Catch e:XmlRpcException
            Return Self.tryAnother(anyType)
        Catch e:Exception
            Return Self.tryAnother(anyType)
        End Try
        Return Null
    End Method
End Type

Type XmlRpcRemoteLogClient_S
    Global jinst:XmlRpcRemoteLogClient_S

    Function jc:XmlRpcRemoteLogClient_S()
        If jinst = Null Then
            jinst = New XmlRpcRemoteLogClient_S
            jinst.jclinit()
        End If
        Return jinst
    End Function

    Method jclinit()
    End Method
End Type


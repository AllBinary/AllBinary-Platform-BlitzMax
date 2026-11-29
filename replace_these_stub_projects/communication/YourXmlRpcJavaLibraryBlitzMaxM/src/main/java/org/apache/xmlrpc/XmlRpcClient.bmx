' Generated Code Do Not Modify
' package org.apache.xmlrpc
' juses XmlRpcHandler URL MalformedURLException NullUtil BasicArrayList XmlRpcException IOException CryptInterface

Type XmlRpcClient Extends JObject Implements XmlRpcHandler
    Field url_XmlRpcClient_t:URL
    

    Method jinit_XmlRpcClient:XmlRpcClient(url_l:String)
        Self.url_XmlRpcClient_t = New URL.jinit_URL(url_l)
        Return Self
    End Method
    

    Method getURL:URL()
        Return Self.url_XmlRpcClient_t
    End Method
    

    Method setBasicAuthentication(user:String, password:String)
    End Method
    

    Method execute:Object(method_:String, params:BasicArrayList)
        Return NullUtil_S.getInstance().NULL_OBJECT
    End Method
    

    Method executeWithCrypt:Object(method_:String, params:BasicArrayList, cryptInterface_l:CryptInterface)
        Return NullUtil_S.getInstance().NULL_OBJECT
    End Method
End Type

Type XmlRpcClient_S
    Global jinst:XmlRpcClient_S

    Function jc:XmlRpcClient_S()
        If jinst = Null Then
            jinst = New XmlRpcClient_S
            jinst.jclinit()
        End If
        Return jinst
    End Function

    Method jclinit()
    End Method
End Type


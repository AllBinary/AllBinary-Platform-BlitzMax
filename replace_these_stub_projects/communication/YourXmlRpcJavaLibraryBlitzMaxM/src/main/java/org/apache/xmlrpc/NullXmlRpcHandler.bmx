' Generated Code Do Not Modify
' package org.apache.xmlrpc
' juses XmlRpcHandler NullUtil BasicArrayList Exception

Type NullXmlRpcHandler Extends JObject Implements XmlRpcHandler

    Method jinit_NullXmlRpcHandler:NullXmlRpcHandler()
        Return Self
    End Method
    

    Method execute:Object(method_:String, params:BasicArrayList)
        Return NullUtil_S.getInstance().NULL_OBJECT
    End Method
End Type

Type NullXmlRpcHandler_S
    Global jinst:NullXmlRpcHandler_S
    Field NULL_XML_RPC_HANDLER:NullXmlRpcHandler

    Function jc:NullXmlRpcHandler_S()
        If jinst = Null Then
            jinst = New NullXmlRpcHandler_S
            jinst.jclinit()
        End If
        Return jinst
    End Function

    Method jclinit()
        Self.NULL_XML_RPC_HANDLER = New NullXmlRpcHandler.jinit_NullXmlRpcHandler()
    End Method
End Type


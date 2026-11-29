' Generated Code Do Not Modify
' package org.apache.xmlrpc
' juses BasicArrayList Exception

Interface XmlRpcHandler
    Method execute:Object(method_:String, params:BasicArrayList)
End Interface

Type XmlRpcHandler_S
    Global jinst:XmlRpcHandler_S

    Function jc:XmlRpcHandler_S()
        If jinst = Null Then
            jinst = New XmlRpcHandler_S
            jinst.jclinit()
        End If
        Return jinst
    End Function

    Method jclinit()
    End Method
End Type


' Generated Code Do Not Modify
' package org.apache.xmlrpc
' juses Exception

Type XmlRpcException Extends Exception
    

    Method jinit_XmlRpcException:XmlRpcException(code:Int, message:String)
        Self.jinit_Exception(message)
        Return Self
    End Method
End Type

Type XmlRpcException_S
    Global jinst:XmlRpcException_S

    Function jc:XmlRpcException_S()
        If jinst = Null Then
            jinst = New XmlRpcException_S
            jinst.jclinit()
        End If
        Return jinst
    End Function

    Method jclinit()
    End Method
End Type


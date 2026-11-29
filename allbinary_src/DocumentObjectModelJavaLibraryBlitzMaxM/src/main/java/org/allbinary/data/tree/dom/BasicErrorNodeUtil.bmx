' Generated Code Do Not Modify
' package org.allbinary.data.tree.dom
' juses ErrorData Node ModDomHelper Exception Document

Type BasicErrorNodeUtil Extends JObject
    

    Method jinit_BasicErrorNodeUtil:BasicErrorNodeUtil()
        Return Self
    End Method
End Type

Type BasicErrorNodeUtil_S
    Global jinst:BasicErrorNodeUtil_S

    Function jc:BasicErrorNodeUtil_S()
        If jinst = Null Then
            jinst = New BasicErrorNodeUtil_S
            jinst.jclinit()
        End If
        Return jinst
    End Function

    Method jclinit()
    End Method
    

    Function get:Node(document_l:Document, errorText:String)
        Try
            Local node_l:Node = document_l.createElement(ErrorData_S.getInstance().NAME)
            node_l.appendChild(ModDomHelper_S.createNameValueNodes(document_l, ErrorData_S.getInstance().TEXT, errorText))
            Return node_l
        Catch e:Exception
            Throw New Exception.jinit_Exception("Error Node Creation Failure")
        End Try
        Return Null
    End Function
End Type


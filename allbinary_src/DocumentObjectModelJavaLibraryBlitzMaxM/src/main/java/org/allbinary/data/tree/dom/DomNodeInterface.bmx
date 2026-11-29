' Generated Code Do Not Modify
' package org.allbinary.data.tree.dom
' juses Node Document Exception

Interface DomNodeInterface
    Method toXmlNode:Node(document_l:Document)
End Interface

Type DomNodeInterface_S
    Global jinst:DomNodeInterface_S

    Function jc:DomNodeInterface_S()
        If jinst = Null Then
            jinst = New DomNodeInterface_S
            jinst.jclinit()
        End If
        Return jinst
    End Function

    Method jclinit()
    End Method
End Type


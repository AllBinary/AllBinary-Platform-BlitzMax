' Generated Code Do Not Modify
' package org.allbinary.data.tree.dom.document
' juses DomDocumentMappingInterface Exception

Interface DomDocumentQueueInterface
    Method offer:Int(domDocumentMappingInterface_l:DomDocumentMappingInterface)
    Method remove:DomDocumentMappingInterface()
End Interface

Type DomDocumentQueueInterface_S
    Global jinst:DomDocumentQueueInterface_S

    Function jc:DomDocumentQueueInterface_S()
        If jinst = Null Then
            jinst = New DomDocumentQueueInterface_S
            jinst.jclinit()
        End If
        Return jinst
    End Function

    Method jclinit()
    End Method
End Type


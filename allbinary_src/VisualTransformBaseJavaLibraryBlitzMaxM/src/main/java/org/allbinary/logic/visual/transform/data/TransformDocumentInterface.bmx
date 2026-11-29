' Generated Code Do Not Modify
' package org.allbinary.logic.visual.transform.data
' juses Node Document

Interface TransformDocumentInterface
    Method getBaseNode:Node()
    Method getDoc:Document()
End Interface

Type TransformDocumentInterface_S
    Global jinst:TransformDocumentInterface_S

    Function jc:TransformDocumentInterface_S()
        If jinst = Null Then
            jinst = New TransformDocumentInterface_S
            jinst.jclinit()
        End If
        Return jinst
    End Function

    Method jclinit()
    End Method
End Type


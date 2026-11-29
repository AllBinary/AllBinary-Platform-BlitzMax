' Generated Code Do Not Modify
' package org.allbinary.logic.visual.transform.data
' juses TransformDocument TransformDocumentInterface Exception

Type TransformDocumentFactory Extends JObject
    

    Method jinit_TransformDocumentFactory:TransformDocumentFactory()
        Return Self
    End Method
End Type

Type TransformDocumentFactory_S
    Global jinst:TransformDocumentFactory_S

    Function jc:TransformDocumentFactory_S()
        If jinst = Null Then
            jinst = New TransformDocumentFactory_S
            jinst.jclinit()
        End If
        Return jinst
    End Function

    Method jclinit()
    End Method
    

    Function getInstance:TransformDocumentInterface()
        Return TransformDocumentInterface(New TransformDocument.jinit_TransformDocument())
    End Function
End Type


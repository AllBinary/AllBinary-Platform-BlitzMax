' Generated Code Do Not Modify
' package org.allbinary.logic.visual.transform.data
' juses TransformStoreDocument TransformDocumentInterface PageContext WeblisketSession Exception SearchRequest

Type TransformStoreDocumentFactory Extends JObject
    

    Method jinit_TransformStoreDocumentFactory:TransformStoreDocumentFactory()
        Return Self
    End Method
End Type

Type TransformStoreDocumentFactory_S
    Global jinst:TransformStoreDocumentFactory_S

    Function jc:TransformStoreDocumentFactory_S()
        If jinst = Null Then
            jinst = New TransformStoreDocumentFactory_S
            jinst.jclinit()
        End If
        Return jinst
    End Function

    Method jclinit()
    End Method
    

    Function getInstance:TransformDocumentInterface(pageContext_l:PageContext, weblisketSession_l:WeblisketSession)
        Return TransformDocumentInterface(New TransformStoreDocument.jinit_TransformStoreDocument(pageContext_l, weblisketSession_l))
    End Function
    

    Function getInstance:TransformDocumentInterface(searchRequest_l:SearchRequest)
        Return TransformDocumentInterface(New TransformStoreDocument.jinit_TransformStoreDocument(searchRequest_l))
    End Function
End Type


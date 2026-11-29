' Generated Code Do Not Modify
' package org.allbinary.logic.visual.transform.data
' juses TransformHttpRequestDocument TransformDocumentInterface PageContext WeblisketSession Exception

Type TransformHttpRequestDocumentFactory Extends JObject
    

    Method jinit_TransformHttpRequestDocumentFactory:TransformHttpRequestDocumentFactory()
        Return Self
    End Method
End Type

Type TransformHttpRequestDocumentFactory_S
    Global jinst:TransformHttpRequestDocumentFactory_S

    Function jc:TransformHttpRequestDocumentFactory_S()
        If jinst = Null Then
            jinst = New TransformHttpRequestDocumentFactory_S
            jinst.jclinit()
        End If
        Return jinst
    End Function

    Method jclinit()
    End Method
    

    Function getInstance:TransformDocumentInterface(pageContext_l:PageContext, weblisketSession_l:WeblisketSession)
        Return TransformDocumentInterface(New TransformHttpRequestDocument.jinit_TransformHttpRequestDocument(pageContext_l, weblisketSession_l))
    End Function
End Type


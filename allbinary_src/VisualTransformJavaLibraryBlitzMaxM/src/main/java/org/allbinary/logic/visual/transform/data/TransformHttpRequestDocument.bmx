' Generated Code Do Not Modify
' package org.allbinary.logic.visual.transform.data
' juses TransformDocumentInterface LogUtil CommonStrings Node Document AcceptableResponseGenerator HttpServletRequest DomDocumentHelper LogConfigTypes LogConfigTypeFactory Exception PageContext WeblisketSession SearchRequest StringMaker XmlDocumentHelper

Type TransformHttpRequestDocument Extends JObject Implements TransformDocumentInterface
    Field logUtil_t:LogUtil
    Field commonStrings_t:CommonStrings
    Field baseNode_TransformHttpRequestDocument:Node
    Field document_TransformHttpRequestDocument_t:Document

    ' Java field initializers and instance blocks run after the super constructor
    Method jfields_TransformHttpRequestDocument()
        Self.logUtil_t = LogUtil_S.getInstance()
        Self.commonStrings_t = CommonStrings_S.getInstance()
    End Method
    

    Method jinit_TransformHttpRequestDocument:TransformHttpRequestDocument(pageContext_l:PageContext, weblisketSession_l:WeblisketSession)
        Self.jfields_TransformHttpRequestDocument()
        Try
            Local contentType:String = AcceptableResponseGenerator_S.getInstance().get(HttpServletRequest(pageContext_l.getRequest()))
            Self.document_TransformHttpRequestDocument_t = DomDocumentHelper_S.create()
            Local contentTypeNode:Node = Self.document_TransformHttpRequestDocument_t.createElement(contentType)
            Local languageTypeNode:Node = Self.document_TransformHttpRequestDocument_t.createElement(TransformHttpRequestDocument_S.jc().language)
            Local localTypeNode:Node = Self.document_TransformHttpRequestDocument_t.createElement(TransformHttpRequestDocument_S.jc().local_)
            Self.baseNode_TransformHttpRequestDocument = localTypeNode
            languageTypeNode.appendChild(localTypeNode)
            contentTypeNode.appendChild(languageTypeNode)
            Self.document_TransformHttpRequestDocument_t.appendChild(contentTypeNode)
            If LogConfigTypes_S.jc().LOGGING.contains(LogConfigTypeFactory_S.getInstance().SQLTAGSERROR) Then
                Self.logUtil_t.putF(Self.log(), Self, Self.commonStrings_t.CONSTRUCTOR)
            End If
        Catch e:Exception
            If LogConfigTypes_S.jc().LOGGING.contains(LogConfigTypeFactory_S.getInstance().SQLTAGSERROR) Then
                Self.logUtil_t.put(Self.commonStrings_t.EXCEPTION, Self, Self.commonStrings_t.CONSTRUCTOR, e)
            End If
            Throw e
        End Try
        Return Self
    End Method
    

    Method jinit_TransformHttpRequestDocument:TransformHttpRequestDocument(searchRequest_l:SearchRequest)
        Self.jfields_TransformHttpRequestDocument()
        Try
            Local contentType:String = searchRequest_l.getContentType()
            Self.document_TransformHttpRequestDocument_t = DomDocumentHelper_S.create()
            Local contentTypeNode:Node = Self.document_TransformHttpRequestDocument_t.createElement(contentType)
            Local languageTypeNode:Node = Self.document_TransformHttpRequestDocument_t.createElement(TransformHttpRequestDocument_S.jc().language)
            Local localTypeNode:Node = Self.document_TransformHttpRequestDocument_t.createElement(TransformHttpRequestDocument_S.jc().local_)
            Self.baseNode_TransformHttpRequestDocument = localTypeNode
            languageTypeNode.appendChild(localTypeNode)
            contentTypeNode.appendChild(languageTypeNode)
            Self.document_TransformHttpRequestDocument_t.appendChild(contentTypeNode)
        Catch e:Exception
            If LogConfigTypes_S.jc().LOGGING.contains(LogConfigTypeFactory_S.getInstance().SQLTAGSERROR) Then
                Self.logUtil_t.put(Self.commonStrings_t.EXCEPTION, Self, Self.commonStrings_t.CONSTRUCTOR, e)
            End If
            Throw e
        End Try
        Return Self
    End Method
    

    Method getBaseNode:Node()
        Return Self.baseNode_TransformHttpRequestDocument
    End Method
    

    Method getDoc:Document()
        Return Self.document_TransformHttpRequestDocument_t
    End Method
    

    Method log:String()
        Local stringBuffer:StringMaker = New StringMaker.jinit_StringMaker()
        If Self.baseNode_TransformHttpRequestDocument <> Null Then
            stringBuffer.append("BaseNode: ")
            stringBuffer.append(Self.baseNode_TransformHttpRequestDocument.getNodeName())
        Else
            stringBuffer.append("Log-Error: BaseNode is Null")
        End If
        stringBuffer.append("~nDocument: ")
        stringBuffer.append(XmlDocumentHelper_S.toString(Self.document_TransformHttpRequestDocument_t))
        Return stringBuffer.toString()
    End Method
End Type

Type TransformHttpRequestDocument_S
    Global jinst:TransformHttpRequestDocument_S
    Field language:String
    Field local_:String

    Function jc:TransformHttpRequestDocument_S()
        If jinst = Null Then
            jinst = New TransformHttpRequestDocument_S
            jinst.jclinit()
        End If
        Return jinst
    End Function

    Method jclinit()
        Self.language = "en"
        Self.local_ = "US"
    End Method
End Type


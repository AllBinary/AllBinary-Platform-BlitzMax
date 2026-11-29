' Generated Code Do Not Modify
' package org.allbinary.logic.visual.transform.data
' juses TransformDocumentInterface LogUtil CommonStrings Node Document DomDocumentHelper LogConfigTypes LogConfigTypeFactory Exception StringMaker XmlDocumentHelper

Type TransformDocument Extends JObject Implements TransformDocumentInterface
    Field logUtil_t:LogUtil
    Field commonStrings_TransformDocument_t:CommonStrings
    Field baseNode_TransformDocument:Node
    Field document_TransformDocument_t:Document

    ' Java field initializers and instance blocks run after the super constructor
    Method jfields_TransformDocument()
        Self.logUtil_t = LogUtil_S.getInstance()
        Self.commonStrings_TransformDocument_t = CommonStrings_S.getInstance()
    End Method
    

    Method jinit_TransformDocument:TransformDocument()
        Self.jfields_TransformDocument()
        Try
            Self.document_TransformDocument_t = DomDocumentHelper_S.create()
            Local allbinaryNode:Node = Self.document_TransformDocument_t.createElement("allbinary")
            Self.baseNode_TransformDocument = allbinaryNode
            Self.document_TransformDocument_t.appendChild(Self.baseNode_TransformDocument)
            If LogConfigTypes_S.jc().LOGGING.contains(LogConfigTypeFactory_S.getInstance().SQLTAGSERROR) Then
                Self.logUtil_t.putF(Self.log(), Self, Self.commonStrings_TransformDocument_t.CONSTRUCTOR)
            End If
        Catch e:Exception
            If LogConfigTypes_S.jc().LOGGING.contains(LogConfigTypeFactory_S.getInstance().SQLTAGSERROR) Then
                Self.logUtil_t.put(Self.commonStrings_TransformDocument_t.EXCEPTION, Self, Self.commonStrings_TransformDocument_t.CONSTRUCTOR, e)
            End If
            Throw e
        End Try
        Return Self
    End Method
    

    Method getBaseNode:Node()
        Return Self.baseNode_TransformDocument
    End Method
    

    Method getDoc:Document()
        Return Self.document_TransformDocument_t
    End Method
    

    Method log:String()
        Local stringBuffer:StringMaker = New StringMaker.jinit_StringMaker()
        If Self.baseNode_TransformDocument <> Null Then
            stringBuffer.append("BaseNode: ")
            stringBuffer.append(Self.baseNode_TransformDocument.getNodeName())
        Else
            stringBuffer.append("Log-Error: BaseNode is Null")
        End If
        stringBuffer.append("~nDocument: ")
        stringBuffer.append(XmlDocumentHelper_S.toString(Self.document_TransformDocument_t))
        Return stringBuffer.toString()
    End Method
End Type

Type TransformDocument_S
    Global jinst:TransformDocument_S

    Function jc:TransformDocument_S()
        If jinst = Null Then
            jinst = New TransformDocument_S
            jinst.jclinit()
        End If
        Return jinst
    End Function

    Method jclinit()
    End Method
End Type


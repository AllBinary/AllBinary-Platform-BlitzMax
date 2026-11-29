' Generated Code Do Not Modify
' package org.allbinary.data.tree.dom.document
' juses Replace StringUtil Exception

Type DocumentToNode Extends JObject
    

    Method jinit_DocumentToNode:DocumentToNode()
        Return Self
    End Method
End Type

Type DocumentToNode_S
    Global jinst:DocumentToNode_S
    Field XMLROOT:String
    Field XMLROOTSTART:String
    Field XMLROOTEND:String
    Field XMLJSPROOTSTART:String
    Field XMLEND:String
    Field XMLJSPROOTENDSTART:String

    Function jc:DocumentToNode_S()
        If jinst = Null Then
            jinst = New DocumentToNode_S
            jinst.jclinit()
        End If
        Return jinst
    End Function

    Method jclinit()
        Self.XMLROOT = "<?xml version=~q1.0~q encoding=~qUTF-8~q?>"
        Self.XMLROOTSTART = "<?xml"
        Self.XMLROOTEND = "?>"
        Self.XMLJSPROOTSTART = "<jsp:root"
        Self.XMLEND = ">"
        Self.XMLJSPROOTENDSTART = "</jsp:root"
    End Method
    

    Function convertDocumentToNodeString:String(documentString:String)
        documentString = DocumentToNode_S.remove(documentString, DocumentToNode_S.jc().XMLJSPROOTSTART, DocumentToNode_S.jc().XMLEND)
        documentString = DocumentToNode_S.remove(documentString, DocumentToNode_S.jc().XMLJSPROOTENDSTART, DocumentToNode_S.jc().XMLEND)
        Local replaceXmlRoot:Replace = New Replace.jinit_Replace(DocumentToNode_S.jc().XMLROOT, StringUtil_S.getInstance().EMPTY_STRING)
        Return replaceXmlRoot.all(documentString)
    End Function
    

    Function removeXmlDefinitionFromDocumentString:String(documentString:String)
        Return DocumentToNode_S.remove(documentString, DocumentToNode_S.jc().XMLROOTSTART, DocumentToNode_S.jc().XMLROOTEND)
    End Function
    

    Function remove:String(documentString:String, start:String, end_:String)
        Local startIndex:Int = 0
        #jl1
        While (JR.setI(startIndex, JR.indexOf(documentString, start))) <> -1
            If startIndex >= 0 Then
                Local endIndex:Int = JR.indexOf(documentString, end_, startIndex)
                If endIndex >= 0 Then
                    Local startString:String = (documentString)[0..startIndex]
                    Local resultString:String = (documentString)[endIndex + 1..]
                    Return (startString + resultString)
                End If
            End If
        Wend
        Return documentString
    End Function
End Type


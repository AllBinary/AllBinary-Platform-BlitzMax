' Generated Code Do Not Modify
' package org.allbinary.logic.control.search
' juses SearchParams URLGLOBALS FREEBLISKET_PATH_GLOBALS Exception ModDomHelper SearchData Node Document

Type TableSearchRequest Extends JObject
    Field xslFile_TableSearchRequest:String
    Field pageName_TableSearchRequest:String
    Field contentType_TableSearchRequest:String
    Field keywords_TableSearchRequest:String
    Field searchParams_TableSearchRequest_t:SearchParams
    

    Method jinit_TableSearchRequest:TableSearchRequest(keywords:String, searchParams_l:SearchParams, xslFile:String, contentType:String)
        Self.keywords_TableSearchRequest = keywords
        Self.searchParams_TableSearchRequest_t = searchParams_l
        Self.xslFile_TableSearchRequest = xslFile
        Self.pageName_TableSearchRequest = Self.pageName_TableSearchRequest
        Self.contentType_TableSearchRequest = contentType
        Return Self
    End Method
    

    Method setKeywords(value:String)
        Self.keywords_TableSearchRequest = value
    End Method
    

    Method setParams(searchParams_l:SearchParams)
        Self.searchParams_TableSearchRequest_t = searchParams_l
    End Method
    

    Method setXslFile(value:String)
        Self.xslFile_TableSearchRequest = value
    End Method
    

    Method setFileBaseName(value:String)
        Self.pageName_TableSearchRequest = value
    End Method
    

    Method setContentType(value:String)
        Self.contentType_TableSearchRequest = value
    End Method
    

    Method getKeywords:String()
        Return Self.keywords_TableSearchRequest
    End Method
    

    Method getParams:SearchParams()
        Return Self.searchParams_TableSearchRequest_t
    End Method
    

    Method getXslFile:String()
        Local path:String = (URLGLOBALS_S.getMainPath() + FREEBLISKET_PATH_GLOBALS_S.getInstance().XSLPATH) + Self.xslFile_TableSearchRequest
        Return path
    End Method
    

    Method getFileBaseName:String()
        Return Self.pageName_TableSearchRequest
    End Method
    

    Method getContentType:String()
        Return Self.contentType_TableSearchRequest
    End Method
    

    Method getFileBaseNameNode:Node(document_l:Document)
        Return ModDomHelper_S.createNameValueNodes(document_l, SearchData_S.jc().FILENAME, Self.getFileBaseName())
    End Method
End Type

Type TableSearchRequest_S
    Global jinst:TableSearchRequest_S

    Function jc:TableSearchRequest_S()
        If jinst = Null Then
            jinst = New TableSearchRequest_S
            jinst.jclinit()
        End If
        Return jinst
    End Function

    Method jclinit()
    End Method
End Type


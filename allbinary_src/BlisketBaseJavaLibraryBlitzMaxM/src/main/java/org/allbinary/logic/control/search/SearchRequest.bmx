' Generated Code Do Not Modify
' package org.allbinary.logic.control.search
' juses AbContext SearchParams StoreFrontInterface HashMap PageContext ModDomHelper SearchData Node Document Exception

Type SearchRequest Extends AbContext
    Field xslFile_SearchRequest:String
    Field pageName_SearchRequest:String
    Field contentType_SearchRequest:String
    Field searchParams_SearchRequest_t:SearchParams
    Field storeFront_SearchRequest:StoreFrontInterface
    

    Method jinit_SearchRequest:SearchRequest(storeFront:StoreFrontInterface, searchParams_l:SearchParams, xslFile:String, contentType:String, propertiesHashMap:HashMap, pageContext_l:PageContext)
        Self.jinit_AbContext(propertiesHashMap, pageContext_l)
        Self.storeFront_SearchRequest = storeFront
        Self.searchParams_SearchRequest_t = searchParams_l
        Self.xslFile_SearchRequest = xslFile
        Self.pageName_SearchRequest = Self.pageName_SearchRequest
        Self.contentType_SearchRequest = contentType
        Return Self
    End Method
    

    Method setStoreFront(storeFront:StoreFrontInterface)
        Self.storeFront_SearchRequest = storeFront
    End Method
    

    Method setParams(searchParams_l:SearchParams)
        Self.searchParams_SearchRequest_t = searchParams_l
    End Method
    

    Method setXslFile(value:String)
        Self.xslFile_SearchRequest = value
    End Method
    

    Method setFileBaseName(value:String)
        Self.pageName_SearchRequest = value
    End Method
    

    Method setContentType(value:String)
        Self.contentType_SearchRequest = value
    End Method
    

    Method getStoreFront:StoreFrontInterface()
        Return Self.storeFront_SearchRequest
    End Method
    

    Method getParams:SearchParams()
        Return Self.searchParams_SearchRequest_t
    End Method
    

    Method getXslFile:String()
        Return Self.xslFile_SearchRequest
    End Method
    

    Method getFileBaseName:String()
        Return Self.pageName_SearchRequest
    End Method
    

    Method getContentType:String()
        Return Self.contentType_SearchRequest
    End Method
    

    Method getFileBaseNameNode:Node(document_l:Document)
        Return ModDomHelper_S.createNameValueNodes(document_l, SearchData_S.jc().FILENAME, Self.getFileBaseName())
    End Method
End Type

Type SearchRequest_S
    Global jinst:SearchRequest_S

    Function jc:SearchRequest_S()
        If jinst = Null Then
            jinst = New SearchRequest_S
            jinst.jclinit()
        End If
        Return jinst
    End Function

    Method jclinit()
    End Method
End Type


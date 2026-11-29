' Generated Code Do Not Modify
' package org.allbinary.logic.control.search
' juses HashMap StdUtil SearchData HttpServletRequest JInteger ModDomHelper Node Document Exception Set ToDomHelper

Type SearchParams Extends JObject
    Field columnsAndSearchValues_SearchParams:HashMap
    Field order_SearchParams:String
    Field sortBy_SearchParams:String
    Field listLength_SearchParams:String
    Field startPage_SearchParams:String
    Field endPage_SearchParams:String
    

    Method jinit_SearchParams:SearchParams(request:HttpServletRequest)
        Self.columnsAndSearchValues_SearchParams = StdUtil_S.getInstance().createHashMap()
        Self.setLength(request.getParameter(SearchData_S.jc().LENGTH))
        Self.setOrder(request.getParameter(SearchData_S.jc().ORDER))
        Local page:String = request.getParameter(SearchData_S.jc().PAGE)
        Self.setStartPage(page)
        Self.setEndPage(page)
        Self.setSortBy(request.getParameter(SearchData_S.jc().SORTBY))
        Local index:Int = 0
        Local columnName:String = request.getParameter(SearchData_S.jc().COLUMNNAME + "[0]")
        Local columnValue:String = request.getParameter(SearchData_S.jc().COLUMNVALUE + "[0]")
        #jl1
        While columnName <> Null
            Self.add(columnName, columnValue)
            index :+ 1
            columnName = request.getParameter(((SearchData_S.jc().COLUMNNAME + "[") + String(index)) + "]")
            columnValue = request.getParameter(((SearchData_S.jc().COLUMNVALUE + "[") + String(index)) + "]")
        Wend
        Return Self
    End Method
    

    Method add(column:String, value:String)
        Self.columnsAndSearchValues_SearchParams.put(column, value)
    End Method
    

    Method setOrder(value:String)
        Self.order_SearchParams = value
    End Method
    

    Method setSortBy(value:String)
        Self.sortBy_SearchParams = value
    End Method
    

    Method setLength(value:String)
        Self.listLength_SearchParams = value
    End Method
    

    Method setStartPage(value:String)
        Self.startPage_SearchParams = value
    End Method
    

    Method setEndPage(value:String)
        Self.endPage_SearchParams = value
    End Method
    

    Method get:HashMap()
        Return Self.columnsAndSearchValues_SearchParams
    End Method
    

    Method getOrder:String()
        Return Self.order_SearchParams
    End Method
    

    Method getSortBy:String()
        Return Self.sortBy_SearchParams
    End Method
    

    Method getLength:String()
        Return Self.listLength_SearchParams
    End Method
    

    Method getLengthInt:JInteger()
        If Self.listLength_SearchParams <> Null Then
            Return New JInteger.jinit_JInteger(Self.listLength_SearchParams)
        Else
            Return New JInteger.jinit_JInteger(0)
        End If
        Return Null
    End Method
    

    Method getStartPage:String()
        Return Self.startPage_SearchParams
    End Method
    

    Method getEndPage:String()
        Return Self.endPage_SearchParams
    End Method
    

    Method getStartPageInt:JInteger()
        If Self.startPage_SearchParams <> Null Then
            Return New JInteger.jinit_JInteger(Self.startPage_SearchParams)
        Else
            Return New JInteger.jinit_JInteger(0)
        End If
        Return Null
    End Method
    

    Method getEndPageInt:JInteger()
        If Self.endPage_SearchParams <> Null Then
            Return New JInteger.jinit_JInteger(Self.endPage_SearchParams)
        Else
            Return New JInteger.jinit_JInteger(0)
        End If
        Return Null
    End Method
    

    Method getParamsNode:Node(document_l:Document)
        Local paramsNode:Node = ModDomHelper_S.createNameValueNodes(document_l, SearchData_S.jc().PARAMS, SearchData_S.jc().PARAMS)
        paramsNode.appendChild(Self.getFieldsNode(document_l))
        paramsNode.appendChild(Self.getOrderNode(document_l))
        paramsNode.appendChild(Self.getSortByNode(document_l))
        paramsNode.appendChild(Self.getLengthNode(document_l))
        Return paramsNode
    End Method
    

    Method getFieldsNode:Node(document_l:Document)
        Local fieldsNode:Node = ModDomHelper_S.createNameValueNodes(document_l, SearchData_S.jc().FIELDS, New JInteger.jinit_JInteger(Self.columnsAndSearchValues_SearchParams.size()).toString())
        Local set_l:Set = Self.columnsAndSearchValues_SearchParams.keySet()
        Local searchValueArray:Object[] = set_l.toArray()
        Local size:Int = searchValueArray.Length
        If 1 Then
            Local index:Int = 0
            #jl2
            While index < size
            Local key:String = String(searchValueArray[index])
            Local searchValue:String = String(Self.columnsAndSearchValues_SearchParams.get(key))
            fieldsNode.appendChild(ModDomHelper_S.createNameValueNodes(document_l, SearchData_S.jc().FIELD_, key, ToDomHelper_S.convertNull(searchValue)))
                index :+ 1
            Wend
        End If
        Return fieldsNode
    End Method
    

    Method getOrderNode:Node(document_l:Document)
        Return ModDomHelper_S.createNameValueNodes(document_l, SearchData_S.jc().ORDER, ToDomHelper_S.convertNull(Self.getOrder()))
    End Method
    

    Method getSortByNode:Node(document_l:Document)
        Return ModDomHelper_S.createNameValueNodes(document_l, SearchData_S.jc().SORTBY, ToDomHelper_S.convertNull(Self.getSortBy()))
    End Method
    

    Method getLengthNode:Node(document_l:Document)
        Return ModDomHelper_S.createNameValueNodes(document_l, SearchData_S.jc().LENGTH, ToDomHelper_S.convertNull(Self.getLength()))
    End Method
End Type

Type SearchParams_S
    Global jinst:SearchParams_S

    Function jc:SearchParams_S()
        If jinst = Null Then
            jinst = New SearchParams_S
            jinst.jclinit()
        End If
        Return jinst
    End Function

    Method jclinit()
    End Method
End Type


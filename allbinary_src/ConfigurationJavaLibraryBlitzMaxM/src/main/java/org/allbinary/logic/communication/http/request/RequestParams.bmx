' Generated Code Do Not Modify
' package org.allbinary.logic.communication.http.request
' juses LogUtil CommonStrings Map HttpServletRequest PageContext RequestData Node StringMaker Set ModDomHelper Exception Document StdUtil HashMap

Type RequestParams Extends JObject
    Field logUtil_t:LogUtil
    Field commonStrings_t:CommonStrings
    Field map_RequestParams_t:Map
    Field KEY_RequestParams:String
    Field VALUE_RequestParams:String

    ' Java field initializers and instance blocks run after the super constructor
    Method jfields_RequestParams()
        Self.logUtil_t = LogUtil_S.getInstance()
        Self.commonStrings_t = CommonStrings_S.getInstance()
        Self.KEY_RequestParams = "Key: "
        Self.VALUE_RequestParams = " Value: "
    End Method
    

    Method jinit_RequestParams:RequestParams()
        Self.jfields_RequestParams()
        Self.logUtil_t.putF("New RequestParams Size: 0", Self, Self.commonStrings_t.CONSTRUCTOR)
        Return Self
    End Method
    

    Method jinit_RequestParams:RequestParams(request:HttpServletRequest)
        Self.jfields_RequestParams()
        Self.map_RequestParams_t = request.getParameterMap()
        Self.logUtil_t.putF("RequestParams Size: " + String(Self.getMap().keySet().size()), Self, Self.commonStrings_t.CONSTRUCTOR)
        Return Self
    End Method
    

    Method jinit_RequestParams:RequestParams(pageContext_l:PageContext)
        Self.jfields_RequestParams()
        Self.map_RequestParams_t = pageContext_l.getRequest().getParameterMap()
        Self.logUtil_t.putF("Request Params Size: " + String(Self.getMap().keySet().size()), Self, Self.commonStrings_t.CONSTRUCTOR)
        Return Self
    End Method
    

    Method setMap(map_l:Map)
        Self.map_RequestParams_t = map_l
    End Method
    

    Method getMap:Map()
        Return Self.map_RequestParams_t
    End Method
    

    Method toXmlNode:Node(document_l:Document)
        Try
            Local node_l:Node = document_l.createElement(RequestData_S.jc().REQUEST)
            Local stringBuffer:StringMaker = New StringMaker.jinit_StringMaker()
            Local keys:Set = Self.map_RequestParams_t.keySet()
            Local keyArray:Object[] = keys.toArray()
            Local size:Int = keyArray.Length
            If 1 Then
                Local i:Int = 0
                #jl1
                While i < size
                Local key:String = String(keyArray[i])
                Local values:String[] = String[](Self.map_RequestParams_t.get(key))
                stringBuffer.delete_(0, stringBuffer.length())
                stringBuffer.append(Self.KEY_RequestParams)
                stringBuffer.append(key)
                stringBuffer.append(Self.VALUE_RequestParams)
                stringBuffer.append(values[0])
                Self.logUtil_t.putF(stringBuffer.toString(), Self, "toXmlNode(document)")
                node_l.appendChild(ModDomHelper_S.createNameValueNodes(document_l, RequestData_S.jc().PARAMETER, JR.newString(key), JR.newString(values[0])))
                    i :+ 1
                Wend
            End If
            Return node_l
        Catch e:Exception
            Self.logUtil_t.put(Self.commonStrings_t.EXCEPTION, Self, "toXmlNode(document)", e)
            Return Null
        End Try
        Return Null
    End Method
    

    Method toHashMap:HashMap()
        Local hashMap_l:HashMap = StdUtil_S.getInstance().createHashMap()
        Local keys:Set = Self.map_RequestParams_t.keySet()
        Local keyArray:Object[] = keys.toArray()
        Local size:Int = keyArray.Length
        Local stringBuffer:StringMaker = New StringMaker.jinit_StringMaker()
        If 1 Then
            Local i:Int = 0
            #jl2
            While i < size
            Local key:String = String(keyArray[i])
            Local values:String[] = String[](Self.map_RequestParams_t.get(key))
            hashMap_l.put(JR.newString(key), JR.newString(values[0]))
                i :+ 1
            Wend
        End If
        stringBuffer.delete_(0, stringBuffer.length())
        stringBuffer.append("RequestParams: ")
        stringBuffer.append(Self.map_RequestParams_t.toString())
        stringBuffer.append("~ntoHashMap: ")
        stringBuffer.append(hashMap_l.toString())
        Self.logUtil_t.putF(stringBuffer.toString(), Self, "toHashMap()")
        Return hashMap_l
    End Method
End Type

Type RequestParams_S
    Global jinst:RequestParams_S

    Function jc:RequestParams_S()
        If jinst = Null Then
            jinst = New RequestParams_S
            jinst.jclinit()
        End If
        Return jinst
    End Function

    Method jclinit()
    End Method
End Type


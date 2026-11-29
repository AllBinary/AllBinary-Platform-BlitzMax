' Generated Code Do Not Modify
' package bundle.input.automation
' juses Map ServiceReference Set Collection StringMaker

Type ServiceReferenceMap Extends JObject Implements Map
    Field serviceReference_ServiceReferenceMap_t:ServiceReference
    

    Method jinit_ServiceReferenceMap:ServiceReferenceMap(serviceReference_l:ServiceReference)
        Self.serviceReference_ServiceReferenceMap_t = serviceReference_l
        Return Self
    End Method
    

    Method size:Int()
        Return -1
    End Method
    

    Method isEmpty:Int()
        Return False
    End Method
    

    Method containsKey:Int(key:Object)
        Return False
    End Method
    

    Method containsValue:Int(value:Object)
        Return False
    End Method
    

    Method get:Object(key:Object)
        Return Self.serviceReference_ServiceReferenceMap_t.getProperty(String(key))
    End Method
    

    Method put:Object(key:Object, value:Object)
        Return Null
    End Method
    

    Method remove:Object(key:Object)
        Return Null
    End Method
    

    Method putAll(m:Map)
    End Method
    

    Method clear()
    End Method
    

    Method keySet:Set()
        Local keyStringArray:String[] = Self.serviceReference_ServiceReferenceMap_t.getPropertyKeys()
        Return Null
    End Method
    

    Method values:Collection()
        Return Null
    End Method
    

    Method entrySet:Set()
        Return Null
    End Method
End Type

Type ServiceReferenceMap_S
    Global jinst:ServiceReferenceMap_S

    Function jc:ServiceReferenceMap_S()
        If jinst = Null Then
            jinst = New ServiceReferenceMap_S
            jinst.jclinit()
        End If
        Return jinst
    End Function

    Method jclinit()
    End Method
    

    Function toString:String(map_l:Map)
        Local stringBuffer:StringMaker = New StringMaker.jinit_StringMaker()
        Return stringBuffer.toString()
    End Function
End Type


' Generated Code Do Not Modify
' package org.allbinary.util
' juses HashMap Map Set

Type ABHashMap Extends HashMap

    Method jinit_ABHashMap:ABHashMap()
        Self.jinit_HashMap()
        Return Self
    End Method
    

    Method size:Int()
        Return Super.size()
    End Method
    

    Method isEmpty:Int()
        Return Super.isEmpty()
    End Method
    

    Method get:Object(key:Object)
        Return Super.get(key)
    End Method
    

    Method containsKey:Int(key:Object)
        Return Super.containsKey(key)
    End Method
    

    Method put:Object(key:Object, value:Object)
        Return Super.put(key, value)
    End Method
    

    Method putAll(map_l:Map)
        Super.putAll(map_l)
    End Method
    

    Method remove:Object(key:Object)
        Return Super.remove(key)
    End Method
    

    Method clear()
        Super.clear()
    End Method
    

    Method containsValue:Int(value:Object)
        Return Super.containsValue(value)
    End Method
    

    Method keySet:Set()
        Return Super.keySet()
    End Method
    

    Method entrySet:Set()
        Return Super.entrySet()
    End Method
    

    Method getOrDefault:Object(key:Object, defaultValue:Object)
        Return Super.getOrDefault(key, defaultValue)
    End Method
    

    Method putIfAbsent:Object(key:Object, value:Object)
        Return Super.putIfAbsent(key, value)
    End Method
    

    Method clone:Object()
        Return Super.clone()
    End Method
End Type

Type ABHashMap_S
    Global jinst:ABHashMap_S

    Function jc:ABHashMap_S()
        If jinst = Null Then
            jinst = New ABHashMap_S
            jinst.jclinit()
        End If
        Return jinst
    End Function

    Method jclinit()
    End Method
End Type


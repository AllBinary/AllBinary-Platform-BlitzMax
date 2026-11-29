' Generated Code Do Not Modify
' package org.allbinary.util
' juses Hashtable Enumeration

Type ABHashtable Extends Hashtable
    

    Method jinit_ABHashtable:ABHashtable()
        Self.jinit_Hashtable()
        Return Self
    End Method
    

    Method size:Int()
        Return Super.size()
    End Method
    

    Method isEmpty:Int()
        Return Super.isEmpty()
    End Method
    

    Method elements:Enumeration()
        Return Super.elements()
    End Method
    

    Method contains:Int(value:Object)
        Return Super.contains(value)
    End Method
    

    Method containsValue:Int(value:Object)
        Return Super.containsValue(value)
    End Method
    

    Method containsKey:Int(key:Object)
        Return Super.containsKey(key)
    End Method
    

    Method get:Object(key:Object)
        Return Super.get(key)
    End Method
    

    Method clear()
        Super.clear()
    End Method
    

    Method clone:Object()
        Return Super.clone()
    End Method
    

    Method toString:String()
        Return Super.toString()
    End Method
    

    Method equals:Int(obj:Object)
        Return Super.equals(obj)
    End Method
    

    Method jhashCode:Int()
        Return Super.jhashCode()
    End Method
End Type

Type ABHashtable_S
    Global jinst:ABHashtable_S

    Function jc:ABHashtable_S()
        If jinst = Null Then
            jinst = New ABHashtable_S
            jinst.jclinit()
        End If
        Return jinst
    End Function

    Method jclinit()
    End Method
End Type


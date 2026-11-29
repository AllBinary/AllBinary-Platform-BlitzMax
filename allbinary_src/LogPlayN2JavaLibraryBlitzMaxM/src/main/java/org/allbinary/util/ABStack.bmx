' Generated Code Do Not Modify
' package org.allbinary.util
' juses Stack

Type ABStack Extends Stack

    Method jinit_ABStack:ABStack()
        Self.jinit_Stack()
        Return Self
    End Method
    

    Method push:Object(item:Object)
        Return Super.push(item)
    End Method
    

    Method pop:Object()
        Return Super.pop()
    End Method
    

    Method peek:Object()
        Return Super.peek()
    End Method
    

    Method empty:Int()
        Return Super.empty()
    End Method
    

    Method search:Int(obj:Object)
        Return Super.search(obj)
    End Method
    

    Method removeElement:Int(obj:Object)
        Return Super.removeElement(obj)
    End Method
End Type

Type ABStack_S
    Global jinst:ABStack_S

    Function jc:ABStack_S()
        If jinst = Null Then
            jinst = New ABStack_S
            jinst.jclinit()
        End If
        Return jinst
    End Function

    Method jclinit()
    End Method
End Type


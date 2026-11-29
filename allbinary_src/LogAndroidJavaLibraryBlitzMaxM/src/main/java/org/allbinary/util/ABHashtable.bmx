' Generated Code Do Not Modify
' package org.allbinary.util
' juses Hashtable

Type ABHashtable Extends Hashtable
    

    Method jinit_ABHashtable:ABHashtable(initialCapacity:Int)
        Self.jinit_Hashtable(initialCapacity)
        Return Self
    End Method
    

    Method jinit_ABHashtable:ABHashtable()
        Self.jinit_Hashtable()
        Return Self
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


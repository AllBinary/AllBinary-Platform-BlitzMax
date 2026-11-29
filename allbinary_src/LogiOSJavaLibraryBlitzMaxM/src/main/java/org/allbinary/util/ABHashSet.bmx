' Generated Code Do Not Modify
' package org.allbinary.util
' juses HashSet

Type ABHashSet Extends HashSet

    Method jinit_ABHashSet:ABHashSet()
        Self.jinit_HashSet()
        Return Self
    End Method
End Type

Type ABHashSet_S
    Global jinst:ABHashSet_S

    Function jc:ABHashSet_S()
        If jinst = Null Then
            jinst = New ABHashSet_S
            jinst.jclinit()
        End If
        Return jinst
    End Function

    Method jclinit()
    End Method
End Type


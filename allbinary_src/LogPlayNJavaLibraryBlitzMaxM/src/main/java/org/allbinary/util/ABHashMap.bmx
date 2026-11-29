' Generated Code Do Not Modify
' package org.allbinary.util
' juses HashMap

Type ABHashMap Extends HashMap

    Method jinit_ABHashMap:ABHashMap()
        Self.jinit_HashMap()
        Return Self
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


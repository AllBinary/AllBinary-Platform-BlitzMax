' Generated Code Do Not Modify
' package org.allbinary.util
' juses PriorityQueue

Type ABPriorityQueue Extends PriorityQueue

    Method jinit_ABPriorityQueue:ABPriorityQueue()
        Self.jinit_PriorityQueue()
        Return Self
    End Method
End Type

Type ABPriorityQueue_S
    Global jinst:ABPriorityQueue_S

    Function jc:ABPriorityQueue_S()
        If jinst = Null Then
            jinst = New ABPriorityQueue_S
            jinst.jclinit()
        End If
        Return jinst
    End Function

    Method jclinit()
    End Method
End Type


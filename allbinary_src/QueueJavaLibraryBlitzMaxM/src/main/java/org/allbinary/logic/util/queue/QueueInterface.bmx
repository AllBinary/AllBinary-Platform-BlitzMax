' Generated Code Do Not Modify
' package org.allbinary.logic.util.queue
' juses Exception

Interface QueueInterface
    Method offer:Int(anyType:Object)
    Method remove(anyType:Object)
    Method remove:Object()
End Interface

Type QueueInterface_S
    Global jinst:QueueInterface_S

    Function jc:QueueInterface_S()
        If jinst = Null Then
            jinst = New QueueInterface_S
            jinst.jclinit()
        End If
        Return jinst
    End Function

    Method jclinit()
    End Method
End Type


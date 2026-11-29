' Generated Code Do Not Modify
' package org.allbinary.thread
' juses Runnable

Interface PriorityRunnable Extends Runnable
    Method getPriority:Int()
    Method isDone:Int()
    Method reset()
End Interface

Type PriorityRunnable_S
    Global jinst:PriorityRunnable_S

    Function jc:PriorityRunnable_S()
        If jinst = Null Then
            jinst = New PriorityRunnable_S
            jinst.jclinit()
        End If
        Return jinst
    End Function

    Method jclinit()
    End Method
End Type


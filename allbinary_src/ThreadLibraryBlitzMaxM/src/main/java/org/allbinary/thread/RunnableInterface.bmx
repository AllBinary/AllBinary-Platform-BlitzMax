' Generated Code Do Not Modify
' package org.allbinary.thread
' juses Runnable Thread Exception

Interface RunnableInterface Extends Runnable
    Method isRunning:Int()
    Method setRunning(isRunning:Int)
    Method setThread(thread_l:Thread)
End Interface

Type RunnableInterface_S
    Global jinst:RunnableInterface_S

    Function jc:RunnableInterface_S()
        If jinst = Null Then
            jinst = New RunnableInterface_S
            jinst.jclinit()
        End If
        Return jinst
    End Function

    Method jclinit()
    End Method
End Type


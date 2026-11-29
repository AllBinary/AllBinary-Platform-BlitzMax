' Generated Code Do Not Modify
' package org.allbinary.thread
' juses PriorityRunnable

Type NullPriorityRunnable Extends JObject Implements PriorityRunnable

    Method jinit_NullPriorityRunnable:NullPriorityRunnable()
        Return Self
    End Method
    

    Method getPriority:Int()
        Return 0
    End Method
    

    Method isDone:Int()
        Return True
    End Method
    

    Method reset()
    End Method
    

    Method run()
    End Method
End Type

Type NullPriorityRunnable_S
    Global jinst:NullPriorityRunnable_S

    Function jc:NullPriorityRunnable_S()
        If jinst = Null Then
            jinst = New NullPriorityRunnable_S
            jinst.jclinit()
        End If
        Return jinst
    End Function

    Method jclinit()
    End Method
End Type


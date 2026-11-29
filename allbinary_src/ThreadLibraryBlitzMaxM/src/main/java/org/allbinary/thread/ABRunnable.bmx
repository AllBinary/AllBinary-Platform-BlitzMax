' Generated Code Do Not Modify
' package org.allbinary.thread
' juses RunnableInterface Thread

Type ABRunnable Extends JObject Implements RunnableInterface
    Field running_ABRunnable:Int

    ' Java field initializers and instance blocks run after the super constructor
    Method jfields_ABRunnable()
        Self.running_ABRunnable = False
    End Method

    Method jinit_ABRunnable:ABRunnable()
        Self.jfields_ABRunnable()
        Return Self
    End Method
    

    Method setThread(thread_l:Thread)
    End Method
    

    Method isRunning:Int()
        Return Self.running_ABRunnable
    End Method
    

    Method setRunning(running:Int)
        Self.running_ABRunnable = running
    End Method
    

    Method run()
    End Method
    

    Method getType:Int()
        Return -1
    End Method
End Type

Type ABRunnable_S
    Global jinst:ABRunnable_S

    Function jc:ABRunnable_S()
        If jinst = Null Then
            jinst = New ABRunnable_S
            jinst.jclinit()
        End If
        Return jinst
    End Function

    Method jclinit()
    End Method
End Type


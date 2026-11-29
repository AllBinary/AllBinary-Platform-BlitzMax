' Generated Code Do Not Modify
' package org.allbinary.thread
' juses NullPriorityRunnable PriorityRunnable Exception Runnable

Type ThreadObjectUtil Extends JObject
    Field NULL_PRIORITY_RUNNABLE:PriorityRunnable

    ' Java field initializers and instance blocks run after the super constructor
    Method jfields_ThreadObjectUtil()
        Self.NULL_PRIORITY_RUNNABLE = New NullPriorityRunnable.jinit_NullPriorityRunnable()
    End Method

    Method jinit_ThreadObjectUtil:ThreadObjectUtil()
        Self.jfields_ThreadObjectUtil()
        Return Self
    End Method
    

    Method notifyObject(anyType:Object)
    End Method
    

    Method waitObject(anyType:Object)
    End Method
    

    Method waitObjectFor(anyType:Object, delay:Long)
    End Method
    

    Method processThread(runnable_l:Runnable)
        runnable_l.run()
    End Method
End Type

Type ThreadObjectUtil_S
    Global jinst:ThreadObjectUtil_S
    Field instance:ThreadObjectUtil

    Function jc:ThreadObjectUtil_S()
        If jinst = Null Then
            jinst = New ThreadObjectUtil_S
            jinst.jclinit()
        End If
        Return jinst
    End Function

    Method jclinit()
        Self.instance = New ThreadObjectUtil.jinit_ThreadObjectUtil()
    End Method
    

    Function getInstance:ThreadObjectUtil()
        Return ThreadObjectUtil_S.jc().instance
    End Function
End Type


' Generated Code Do Not Modify
' package org.allbinary.thread
' juses ThreadPool LogUtil Runnable

Type ImageThreadPool Extends ThreadPool
    ' logUtil is the field of ThreadPool

    ' Java field initializers and instance blocks run after the super constructor
    Method jfields_ImageThreadPool()
        Self.logUtil_t = LogUtil_S.getInstance()
    End Method
    

    Method jinit_ImageThreadPool:ImageThreadPool(poolName:String, numThreads:Int, priority:Int)
        Self.jinit_ThreadPool(poolName, numThreads, priority)
        Self.jfields_ImageThreadPool()
        Return Self
    End Method
    

    Method runTask(task:Runnable)
        Super.runTask(task)
    End Method
    

    Method startTask(task:Runnable)
    End Method
    

    Method completedTask(task:Runnable)
    End Method
End Type

Type ImageThreadPool_S
    Global jinst:ImageThreadPool_S
    Field instance:ThreadPool

    Function jc:ImageThreadPool_S()
        If jinst = Null Then
            jinst = New ImageThreadPool_S
            jinst.jclinit()
        End If
        Return jinst
    End Function

    Method jclinit()
        Self.instance = New ImageThreadPool.jinit_ImageThreadPool("ImageLoader", 1, ThreadPool_S.jc().NORMAL_PRIORITY)
    End Method
    

    Function getInstance:ThreadPool()
        Return ImageThreadPool_S.jc().instance
    End Function
End Type


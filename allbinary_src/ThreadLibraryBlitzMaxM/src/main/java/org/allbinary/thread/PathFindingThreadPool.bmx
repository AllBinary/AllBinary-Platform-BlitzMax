' Generated Code Do Not Modify
' package org.allbinary.thread
' juses ThreadPool PriorityRunnable Runnable

Type PathFindingThreadPool Extends ThreadPool
    

    Method jinit_PathFindingThreadPool:PathFindingThreadPool(poolName:String, numThreads:Int, priority:Int)
        Self.jinit_ThreadPool(poolName, numThreads, ThreadPool_S.jc().NORMAL_PRIORITY)
        Return Self
    End Method
    

    Method runTaskWithPriority(task:PriorityRunnable)
        Super.runTaskWithPriority(task)
    End Method
    

    Method runTask(task:Runnable)
        Super.runTask(task)
    End Method
    

    Method startTask(task:Runnable)
    End Method
    

    Method completedTask(task:Runnable)
    End Method
End Type

Type PathFindingThreadPool_S
    Global jinst:PathFindingThreadPool_S
    Field instance:ThreadPool

    Function jc:PathFindingThreadPool_S()
        If jinst = Null Then
            jinst = New PathFindingThreadPool_S
            jinst.jclinit()
        End If
        Return jinst
    End Function

    Method jclinit()
        Self.instance = New PathFindingThreadPool.jinit_PathFindingThreadPool("PathFinding", 1, 1)
    End Method
    

    Function getInstance:ThreadPool()
        Return PathFindingThreadPool_S.jc().instance
    End Function
End Type


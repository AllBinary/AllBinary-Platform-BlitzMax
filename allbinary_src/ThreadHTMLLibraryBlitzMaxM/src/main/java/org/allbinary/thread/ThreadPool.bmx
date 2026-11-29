' Generated Code Do Not Modify
' package org.allbinary.thread
' juses LogUtil CommonStrings NullRunnable ThreadPoolStrings ThreadObjectUtil BasicArrayListD BasicArrayList PriorityRunnable Runnable Exception InterruptedException

Type ThreadPool Extends JObject
    Field logUtil_t:LogUtil
    Field commonStrings_t:CommonStrings
    Field NULL_RUNNABLE:NullRunnable
    Field threadPoolStrings_t:ThreadPoolStrings
    Field threadObjectUtil_t:ThreadObjectUtil
    Field isAlive_ThreadPool:Int
    Field taskQueue_ThreadPool:BasicArrayList
    Field numThreads_ThreadPool:Int
    Field runningTask_ThreadPool:Int
    Field currentPriorityRunnable_ThreadPool:PriorityRunnable

    ' Java field initializers and instance blocks run after the super constructor
    Method jfields_ThreadPool()
        Self.logUtil_t = LogUtil_S.getInstance()
        Self.commonStrings_t = CommonStrings_S.getInstance()
        Self.NULL_RUNNABLE = NullRunnable_S.getInstance()
        Self.threadPoolStrings_t = ThreadPoolStrings_S.getInstance()
        Self.threadObjectUtil_t = ThreadObjectUtil_S.getInstance()
        Self.taskQueue_ThreadPool = New BasicArrayListD.jinit_BasicArrayListD()
        Self.currentPriorityRunnable_ThreadPool = Self.threadObjectUtil_t.NULL_PRIORITY_RUNNABLE
    End Method
    

    Method jinit_ThreadPool:ThreadPool(poolName:String, numThreads:Int, priority:Int)
        Self.jfields_ThreadPool()
        Return Self
    End Method
    

    Method runAPriorityTask()
        If (Not Self.currentPriorityRunnable_ThreadPool.isDone()) Then
            Self.currentPriorityRunnable_ThreadPool.run()
        Else
            Local runnable_l:Runnable = Self.getTask()
            If runnable_l = Self.NULL_RUNNABLE Then
                Return
            End If
            Self.currentPriorityRunnable_ThreadPool = PriorityRunnable(runnable_l)
            If (Not (Self.currentPriorityRunnable_ThreadPool = Self.threadObjectUtil_t.NULL_PRIORITY_RUNNABLE)) Then
                Self.currentPriorityRunnable_ThreadPool.reset()
                Self.currentPriorityRunnable_ThreadPool.run()
            End If
        End If
    End Method
    

    Method runATask()
        Local runnable_l:Runnable = Self.getTask()
        If runnable_l <> Null Then
            runnable_l.run()
        End If
    End Method
    

    Method init()
        If (Not Self.isAlive_ThreadPool) Then
            Self.isAlive_ThreadPool = True
            Self.taskQueue_ThreadPool = New BasicArrayListD.jinit_BasicArrayListD()
        End If
    End Method
    

    Method runTaskWithPriority(task:PriorityRunnable)
        If (Not Self.isAlive_ThreadPool) Then
            Self.init()
        End If
        If task <> Null Then
            Local size:Int = Self.taskQueue_ThreadPool.size()
            Local runnable_l:PriorityRunnable
            Local lowerPriorityRunnable:PriorityRunnable = Self.threadObjectUtil_t.NULL_PRIORITY_RUNNABLE
            If 1 Then
                Local index:Int = 0
                #jl1
                While index < size
                runnable_l = PriorityRunnable(Self.taskQueue_ThreadPool.get(index))
                If runnable_l.getPriority() > task.getPriority() Then
                    lowerPriorityRunnable = runnable_l
                    Exit jl1
                End If
                    index :+ 1
                Wend
            End If
            If lowerPriorityRunnable = Self.threadObjectUtil_t.NULL_PRIORITY_RUNNABLE Then
                Self.taskQueue_ThreadPool.add(task)
            Else
                Local index:Int = Self.taskQueue_ThreadPool.indexOf(lowerPriorityRunnable)
                Self.taskQueue_ThreadPool.addAt(index, task)
            End If
        End If
    End Method
    

    Method runTask(task:Runnable)
        If (Not Self.isAlive_ThreadPool) Then
            Self.init()
        End If
        If task <> Null Then
            Self.taskQueue_ThreadPool.add(task)
        End If
    End Method
    

    Method getTask:Runnable()
        If Self.taskQueue_ThreadPool.isEmpty() Then
            Return Self.NULL_RUNNABLE
        End If
        Return Runnable(Self.taskQueue_ThreadPool.removeAt(0))
    End Method
    

    Method clear()
        Self.taskQueue_ThreadPool.clear()
    End Method
    

    Method close()
        If Self.isAlive_ThreadPool Then
            Self.isAlive_ThreadPool = False
            Self.taskQueue_ThreadPool.clear()
            Self.currentPriorityRunnable_ThreadPool = Self.threadObjectUtil_t.NULL_PRIORITY_RUNNABLE
        End If
    End Method
    

    Method join()
        Self.isAlive_ThreadPool = False
        Self.taskQueue_ThreadPool.clear()
        Self.currentPriorityRunnable_ThreadPool = Self.threadObjectUtil_t.NULL_PRIORITY_RUNNABLE
    End Method
    

    Method isBusy:Int()
        If (Not Self.isAlive_ThreadPool) Then
            Return False
        End If
        If Self.taskQueue_ThreadPool.size() > 0 Then
            Return True
        End If
        If Self.runningTask_ThreadPool Then
            Return True
        End If
        Return False
    End Method
    

    Method threadStarted()
    End Method
    

    Method threadStopped()
        If Self.numThreads_ThreadPool = 1 Then
            Self.isAlive_ThreadPool = False
            Self.taskQueue_ThreadPool.clear()
            Self.currentPriorityRunnable_ThreadPool = Self.threadObjectUtil_t.NULL_PRIORITY_RUNNABLE
        End If
    End Method
    

    Method startTask(task:Runnable)
    End Method
    

    Method completedTask(task:Runnable)
    End Method
End Type

Type ThreadPool_S
    Global jinst:ThreadPool_S
    Field NORMAL_PRIORITY:Int

    Function jc:ThreadPool_S()
        If jinst = Null Then
            jinst = New ThreadPool_S
            jinst.jclinit()
        End If
        Return jinst
    End Function

    Method jclinit()
        Self.NORMAL_PRIORITY = 5
    End Method
End Type


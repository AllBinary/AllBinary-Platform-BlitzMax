' Generated Code Do Not Modify
' package org.allbinary.thread
' juses Thread LogUtil CommonStrings NullRunnable ThreadPoolStrings ThreadObjectUtil BasicArrayListUtil BasicArrayList BasicArrayListD PooledThread RuntimeException Exception PriorityRunnable Runnable InterruptedException StringMaker

Type ThreadPool Extends JObject
    Field logUtil_t:LogUtil
    Field commonStrings_t:CommonStrings
    Field NULL_RUNNABLE:NullRunnable
    Field threadPoolStrings_t:ThreadPoolStrings
    Field threadObjectUtil_t:ThreadObjectUtil
    Field poolName_ThreadPool:String
    Field priority_ThreadPool:Int
    Field isAlive_ThreadPool:Int
    Field taskQueue_ThreadPool:BasicArrayList
    Field threadID_ThreadPool:Int
    Field numThreads_ThreadPool:Int
    Field runningTask:Int

    ' Java field initializers and instance blocks run after the super constructor
    Method jfields_ThreadPool()
        Self.logUtil_t = LogUtil_S.getInstance()
        Self.commonStrings_t = CommonStrings_S.getInstance()
        Self.NULL_RUNNABLE = NullRunnable_S.getInstance()
        Self.threadPoolStrings_t = ThreadPoolStrings_S.getInstance()
        Self.threadObjectUtil_t = ThreadObjectUtil_S.getInstance()
        Self.isAlive_ThreadPool = False
        Self.taskQueue_ThreadPool = BasicArrayListUtil_S.getInstance().getImmutableInstance()
    End Method
    

    Method jinit_ThreadPool:ThreadPool(poolName:String, numThreads:Int, priority:Int)
        Self.jfields_ThreadPool()
        Self.poolName_ThreadPool = poolName
        Self.priority_ThreadPool = priority
        Self.numThreads_ThreadPool = numThreads
        Return Self
    End Method
    

    Method init()
        If (Not Self.isAlive_ThreadPool) Then
            Self.isAlive_ThreadPool = True
            Self.taskQueue_ThreadPool = New BasicArrayListD.jinit_BasicArrayListD()
            Local pooledThread_l:PooledThread
            If 1 Then
                Local i:Int = 0
                #jl1
                While i < Self.numThreads_ThreadPool
                pooledThread_l = New PooledThread.jinit_PooledThread(Self)
                pooledThread_l.setPriority(Self.priority_ThreadPool)
                pooledThread_l.start()
                    i :+ 1
                Wend
            End If
        End If
    End Method
    

    Method runAPriorityTask()
        Throw New RuntimeException.jinit_RuntimeException()
    End Method
    

    Method runTaskWithPriority(task:PriorityRunnable)
        If 1 Then
            If (Not Self.isAlive_ThreadPool) Then
                Self.init()
            End If
            If task <> Null Then
                Local size:Int = Self.taskQueue_ThreadPool.size()
                Local runnable_l:PriorityRunnable
                Local lowerPriorityRunnable:PriorityRunnable = Self.threadObjectUtil_t.NULL_PRIORITY_RUNNABLE
                If 1 Then
                    Local index:Int = 0
                    #jl2
                    While index < size
                    runnable_l = PriorityRunnable(Self.taskQueue_ThreadPool.get(index))
                    If runnable_l.getPriority() > task.getPriority() Then
                        lowerPriorityRunnable = runnable_l
                        Exit jl2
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
                JR.notify(Self)
            End If
        End If
    End Method
    

    Method runTask(task:Runnable)
        If 1 Then
            If (Not Self.isAlive_ThreadPool) Then
                Self.init()
            End If
            If task <> Null Then
                Self.taskQueue_ThreadPool.add(task)
                JR.notify(Self)
            End If
        End If
    End Method
    

    Method getTask:Runnable()
        If 1 Then
            #jl3
            While Self.taskQueue_ThreadPool.size() = 0
                If (Not Self.isAlive_ThreadPool) Then
                    Return Self.NULL_RUNNABLE
                End If
                JR.wait(Self)
            Wend
            Local runnable_l:Runnable = Runnable(Self.taskQueue_ThreadPool.removeAt(0))
            Return runnable_l
        End If
        Return Null
    End Method
    

    Method clear()
        If 1 Then
            If Self.isAlive_ThreadPool Then
                Self.taskQueue_ThreadPool.clear()
            End If
        End If
    End Method
    

    Method close()
        If 1 Then
            If Self.isAlive_ThreadPool Then
                Self.isAlive_ThreadPool = False
                Self.taskQueue_ThreadPool.clear()
            End If
        End If
    End Method
    

    Method join()
        If 1 Then
            Self.isAlive_ThreadPool = False
            Self.taskQueue_ThreadPool.clear()
            JR.notifyAll(Self)
        End If
    End Method
    

    Method isBusy:Int()
        If (Not Self.isAlive_ThreadPool) Then
            Return False
        End If
        If Self.taskQueue_ThreadPool.size() > 0 Then
            Return True
        End If
        If Self.runningTask Then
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
        End If
    End Method
    

    Method startTask(task:Runnable)
    End Method
    

    Method completedTask(task:Runnable)
    End Method
    

    Method createName:String()
        Return New StringMaker.jinit_StringMaker().append(Self.poolName_ThreadPool).append(ThreadPool_S.jc().ROOT_NAME).appendint(JR.postAddI(Self.threadID_ThreadPool, 1)).toString()
    End Method
End Type

Type ThreadPool_S
    Global jinst:ThreadPool_S
    Field ROOT_NAME:String
    Field NORMAL_PRIORITY:Int

    Function jc:ThreadPool_S()
        If jinst = Null Then
            jinst = New ThreadPool_S
            jinst.jclinit()
        End If
        Return jinst
    End Function

    Method jclinit()
        Self.ROOT_NAME = "-PooledThread-"
        Self.NORMAL_PRIORITY = Thread_S.jc().NORM_PRIORITY
    End Method
End Type


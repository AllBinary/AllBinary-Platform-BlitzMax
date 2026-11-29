' Generated Code Do Not Modify
' package org.allbinary.thread
' juses ThreadPool StringMaker StringUtil JSystem Runnable

Type MusicThreadPool Extends ThreadPool
    

    Method jinit_MusicThreadPool:MusicThreadPool(poolName:String, numThreads:Int, priority:Int)
        Self.jinit_ThreadPool(poolName, numThreads, priority)
        Return Self
    End Method
    

    Method runTask(task:Runnable)
        Self.logUtil_t.putF(New StringMaker.jinit_StringMaker().append(StringUtil_S.getInstance().toString(task)).appendlong(JSystem_S.currentTimeMillis()).toString(), Self, Self.threadPoolStrings_t.ADD_TASK)
        Super.runTask(task)
    End Method
    

    Method startTask(task:Runnable)
        Self.logUtil_t.putF(New StringMaker.jinit_StringMaker().append(Self.threadPoolStrings_t.START_TASK).append(StringUtil_S.getInstance().toString(task)).appendlong(JSystem_S.currentTimeMillis()).toString(), Self, Self.commonStrings_t.RUN)
    End Method
    

    Method completedTask(task:Runnable)
        Self.logUtil_t.putF(New StringMaker.jinit_StringMaker().append(Self.threadPoolStrings_t.COMPLETE_TASK).append(StringUtil_S.getInstance().toString(task)).appendlong(JSystem_S.currentTimeMillis()).toString(), Self, Self.commonStrings_t.RUN)
    End Method
End Type

Type MusicThreadPool_S
    Global jinst:MusicThreadPool_S
    Field THREAD_POOL:ThreadPool

    Function jc:MusicThreadPool_S()
        If jinst = Null Then
            jinst = New MusicThreadPool_S
            jinst.jclinit()
        End If
        Return jinst
    End Function

    Method jclinit()
        Self.THREAD_POOL = New ThreadPool.jinit_ThreadPool("Music", 2, ThreadPool_S.jc().NORMAL_PRIORITY)
    End Method
    

    Function getInstance:ThreadPool()
        Return MusicThreadPool_S.jc().THREAD_POOL
    End Function
End Type


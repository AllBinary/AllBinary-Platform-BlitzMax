' Generated Code Do Not Modify
' package org.allbinary.thread
' juses ThreadPool StringMaker StringUtil JSystem Runnable

Type SecondaryThreadPool Extends ThreadPool
    

    Method jinit_SecondaryThreadPool:SecondaryThreadPool(poolName:String, numThreads:Int, priority:Int)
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

Type SecondaryThreadPool_S
    Global jinst:SecondaryThreadPool_S
    Field instance:ThreadPool

    Function jc:SecondaryThreadPool_S()
        If jinst = Null Then
            jinst = New SecondaryThreadPool_S
            jinst.jclinit()
        End If
        Return jinst
    End Function

    Method jclinit()
        Self.instance = New SecondaryThreadPool.jinit_SecondaryThreadPool("Secondary", 1, ThreadPool_S.jc().NORMAL_PRIORITY)
    End Method
    

    Function getInstance:ThreadPool()
        Return SecondaryThreadPool_S.jc().instance
    End Function
End Type


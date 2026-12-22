' Generated Code Do Not Modify
' package org.allbinary.thread
' juses Thread LogUtil CommonStrings ThreadObjectUtil ThreadPool Runnable InterruptedException StringMaker StringUtil Exception

Type PooledThread Extends Thread
    Field logUtil_PooledThread_t:LogUtil
    Field commonStrings_PooledThread_t:CommonStrings
    Field threadObjectUtil_PooledThread_t:ThreadObjectUtil
    Field threadPool_PooledThread_t:ThreadPool
    Field INTERRUPT_EXCEPTION_PooledThread:String

    ' Java field initializers and instance blocks run after the super constructor
    Method jfields_PooledThread()
        Self.logUtil_PooledThread_t = LogUtil_S.getInstance()
        Self.commonStrings_PooledThread_t = CommonStrings_S.getInstance()
        Self.threadObjectUtil_PooledThread_t = ThreadObjectUtil_S.getInstance()
        Self.INTERRUPT_EXCEPTION_PooledThread = "Exit InterruptedException"
    End Method
    

    Method jinit_PooledThread:PooledThread(threadPool_l:ThreadPool)
        Self.jinit_Thread(threadPool_l.createName())
        Self.jfields_PooledThread()
        Self.logUtil_PooledThread_t.putF(Self.commonStrings_PooledThread_t.CONSTRUCTOR_t, Self, Self.commonStrings_PooledThread_t.CONSTRUCTOR_t)
        Self.threadPool_PooledThread_t = threadPool_l
        Return Self
    End Method
    

    Method run()
        Self.threadPool_PooledThread_t.threadStarted()
        #jl1
        While jr_true
            Local task2:Runnable = Self.threadObjectUtil_PooledThread_t.NULL_PRIORITY_RUNNABLE
            Try
                task2 = Self.threadPool_PooledThread_t.getTask()
                Self.threadPool_PooledThread_t.runningTask = True
                Self.threadPool_PooledThread_t.startTask(task2)
            Catch ex:InterruptedException
                Local logUtil_l:LogUtil = LogUtil_S.getInstance()
                logUtil_l.putF(Self.INTERRUPT_EXCEPTION_PooledThread, Self, Self.commonStrings_PooledThread_t.RUN)
                Exit jl1
            End Try
            If Object(task2) = Object(Self.threadObjectUtil_PooledThread_t.NULL_PRIORITY_RUNNABLE) Then
                Exit jl1
            End If
            Try
                task2.run()
                Self.threadPool_PooledThread_t.completedTask(task2)
                Self.threadPool_PooledThread_t.runningTask = False
            Catch e:Exception
                Local logUtil_l:LogUtil = LogUtil_S.getInstance()
                logUtil_l.put(New StringMaker.jinit_StringMaker().append(Self.commonStrings_PooledThread_t.EXCEPTION_LABEL).append(StringUtil_S.getInstance().toString(task2)).toString(), Self, Self.commonStrings_PooledThread_t.RUN, e)
            End Try
        Wend
        Self.threadPool_PooledThread_t.threadStopped()
    End Method
End Type

Type PooledThread_S
    Global jinst:PooledThread_S

    Function jc:PooledThread_S()
        If jinst = Null Then
            jinst = New PooledThread_S
            jinst.jclinit()
        End If
        Return jinst
    End Function

    Method jclinit()
    End Method
End Type


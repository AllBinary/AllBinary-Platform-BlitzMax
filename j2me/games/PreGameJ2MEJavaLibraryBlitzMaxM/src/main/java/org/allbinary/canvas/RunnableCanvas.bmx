' Generated Code Do Not Modify
' package org.allbinary.canvas
' juses MyCanvas RunnableInterface NullUtil StdUtil ABSystemWrapper TsUtil NullThread Thread TimeDelayHelper NullWaitGameRunnable Processor CommonLabels ThreadObjectUtil CommonStrings StringMaker RunnableCanvasRefreshHelper CommandListener BasicArrayList StringUtil Exception

Type RunnableCanvas Extends MyCanvas Implements RunnableInterface
    Field nullUtil_t:NullUtil
    Field stdUtil_t:StdUtil
    Field systemWrapper:ABSystemWrapper
    Field tsUtil_t:TsUtil
    Field thread_RunnableCanvas_u0_t:Thread
    Field currentThread_RunnableCanvas:Thread
    Field running_RunnableCanvas:Int
    Field loopTimeHelper:TimeDelayHelper
    Field runnableCanvasRefreshHelper:Processor
    Field commonLabels_t:CommonLabels
    Field threadObjectUtil_t:ThreadObjectUtil
    Field SET_RUNNING:String
    Field IS_RUNNING_RunnableCanvas:String
    Field THREAD_RunnableCanvas_u6_t:String
    Field NOT_EQUAL_RunnableCanvas:String
    Field PAUSE_SLEEP_RunnableCanvas:String
    Field START_PAUSE_RunnableCanvas:String
    Field END_PAUSE_RunnableCanvas:String
    Field PROCESS_LOOP_SLEEP_RunnableCanvas:String
    Field pauseWait_RunnableCanvas:Long
    Field notified_RunnableCanvas:Int

    ' Java field initializers and instance blocks run after the super constructor
    Method jfields_RunnableCanvas()
        Self.nullUtil_t = NullUtil_S.getInstance()
        Self.stdUtil_t = StdUtil_S.getInstance()
        Self.systemWrapper = ABSystemWrapper_S.getInstance()
        Self.tsUtil_t = TsUtil_S.getInstance()
        Self.thread_RunnableCanvas_u0_t = NullThread_S.jc().NULL_THREAD
        Self.currentThread_RunnableCanvas = NullThread_S.jc().NULL_THREAD
        Self.loopTimeHelper = New TimeDelayHelper.jinit_TimeDelayHelper(NullWaitGameRunnable_S.getInstance().WAIT)
        Self.runnableCanvasRefreshHelper = Processor_S.getInstance()
        Self.commonLabels_t = CommonLabels_S.getInstance()
        Self.threadObjectUtil_t = ThreadObjectUtil_S.getInstance()
        Self.SET_RUNNING = "setRunning"
        Self.IS_RUNNING_RunnableCanvas = "isRunning"
        Self.THREAD_RunnableCanvas_u6_t = "Thread: "
        Self.NOT_EQUAL_RunnableCanvas = " != "
        Self.PAUSE_SLEEP_RunnableCanvas = "pause sleep"
        Self.START_PAUSE_RunnableCanvas = "start pause - game thread sleep at: "
        Self.END_PAUSE_RunnableCanvas = "end pause - game thread sleep at: "
        Self.PROCESS_LOOP_SLEEP_RunnableCanvas = "processLoopSleep"
        Self.pauseWait_RunnableCanvas = 0:Long
        Self.notified_RunnableCanvas = False
    End Method
    

    Method jinit_RunnableCanvas:RunnableCanvas(commandListener_l:CommandListener, childNameList:BasicArrayList, hasParam:Int)
        Self.jinit_MyCanvas(CommonStrings_S.getInstance().UNKNOWN, childNameList)
        Self.jfields_RunnableCanvas()
        Self.logUtil_t.putF(New StringMaker.jinit_StringMaker().append("RunnableCanvas delay: ").appendint(Self.loopTimeHelper.delay).toString(), Self, Self.commonStrings_t.CONSTRUCTOR_t)
        Self.runnableCanvasRefreshHelper = New RunnableCanvasRefreshHelper.jinit_RunnableCanvasRefreshHelper(Self)
        If commandListener_l <> Null Then
            Self.initCommands(commandListener_l)
        ElseIf hasParam Then
            Self.logUtil_t.putF("commandListener was null", Self, "initCommands")
        End If
        Return Self
    End Method
    

    Method initCommands(cmdListener:CommandListener)
        Self.logUtil_t.putF(Self.commonStrings_t.NOT_IMPLEMENTED, Self, "initCommands")
    End Method
    

    Method isMainCanvas:Int()
        If Self.getCustomCommandListener() <> Null Then
            Return True
        Else
            Return False
        End If
        Return False
    End Method
    

    Method setThread(thread_l:Thread)
        Self.thread_RunnableCanvas_u0_t = thread_l
    End Method
    

    Method setRunning(running:Int)
        Self.running_RunnableCanvas = running
        If (Not Self.running_RunnableCanvas) Then
            Self.thread_RunnableCanvas_u0_t = NullThread_S.jc().NULL_THREAD
            If 1 Then
                Self.threadObjectUtil_t.notifyObject(Self)
            End If
        End If
        Self.logUtil_t.putF(New StringMaker.jinit_StringMaker().append(Self.IS_RUNNING_RunnableCanvas).appendboolean(Self.running_RunnableCanvas).toString(), Self, Self.SET_RUNNING)
    End Method
    

    Method isRunning:Int()
        If Self.thread_RunnableCanvas_u0_t = Self.currentThread_RunnableCanvas Then
            Return Self.running_RunnableCanvas
        Else
            Local stringBuffer:StringMaker = New StringMaker.jinit_StringMaker()
            stringBuffer.append(Self.THREAD_RunnableCanvas_u6_t)
            If Self.thread_RunnableCanvas_u0_t <> Null Then
                stringBuffer.append(Self.thread_RunnableCanvas_u0_t.toString())
            End If
            stringBuffer.append(Self.NOT_EQUAL_RunnableCanvas)
            If Self.currentThread_RunnableCanvas <> Null Then
                stringBuffer.append(StringUtil_S.getInstance().toString(Self.currentThread_RunnableCanvas))
            End If
            Self.logUtil_t.putF(stringBuffer.toString(), Self, Self.IS_RUNNING_RunnableCanvas)
            Return False
        End If
        Return False
    End Method
    

    Method getLoopTimeHelperP:TimeDelayHelper()
        Return Self.loopTimeHelper
    End Method
    

    Method setWait(wait:Int)
        Self.loopTimeHelper.delay = wait
        Self.pauseWait_RunnableCanvas = Long(wait) * 3:Long
        Self.logUtil_t.putF(New StringMaker.jinit_StringMaker().append("setWait - delay: ").appendint(Self.loopTimeHelper.delay).toString(), Self, Self.commonStrings_t.CONSTRUCTOR_t)
    End Method
    

    Method getWait:Int()
        Return Self.loopTimeHelper.delay
    End Method
    

    Method setCurrentThread()
        Self.currentThread_RunnableCanvas = Thread_S.currentThread()
    End Method
    

    Method setCurrentThreadFake()
        Self.currentThread_RunnableCanvas = Self.thread_RunnableCanvas_u0_t
    End Method
    

    Method showNotify()
        Try
            Self.stopWaiting()
        Catch e:Exception
            Self.logUtil_t.put(Self.commonStrings_t.EXCEPTION_t, Self, "showNotify", e)
        End Try
    End Method
    

    Method stopWaiting()
        Self.notified_RunnableCanvas = True
        If 1 Then
            Self.threadObjectUtil_t.notifyObject(Self)
        End If
        Self.repaint()
    End Method
    

    Method waitOnNotify(wait:Long)
        If (Not Self.notified_RunnableCanvas) Then
            If wait > 0:Long Then
                Self.threadObjectUtil_t.waitObjectFor(Self, wait)
            Else
                Self.threadObjectUtil_t.waitObject(Self)
            End If
        End If
    End Method
    

    Method processSleep()
        Thread_S.sleep(Self.pauseWait_RunnableCanvas)
    End Method
    

    Method isPausable:Int()
        Return False
    End Method
    

    Method processGameSleep(sleep:Long)
        Thread_S.sleep(sleep)
    End Method
    

    Method processLoopSleep()
        Self.runnableCanvasRefreshHelper.process()
        If Self.isPaused() Then
            Local stringMaker_l:StringMaker = New StringMaker.jinit_StringMaker()
            If Self.isRunning() And (Not Self.isSingleThread()) Then
                stringMaker_l.delete_(0, stringMaker_l.length())
                Local currentTimeMillis:Long = Self.systemWrapper.currentTimeMillis()
                Self.logUtil_t.putF(stringMaker_l.append(Self.START_PAUSE_RunnableCanvas).appendlong(currentTimeMillis).append(Self.PAUSE_SLEEP_RunnableCanvas).appendlong(Self.pauseWait_RunnableCanvas).toString(), Self, Self.PROCESS_LOOP_SLEEP_RunnableCanvas)
                #jl1
                While (Self.isPaused() And Self.isRunning()) And (Not Self.isSingleThread())
                    Self.processSleep()
                    If (Not Self.isPausable()) Then
                        stringMaker_l.delete_(0, stringMaker_l.length())
                        Self.logUtil_t.putF(stringMaker_l.append(Self.END_PAUSE_RunnableCanvas).appendlong(currentTimeMillis).toString(), Self, Self.PROCESS_LOOP_SLEEP_RunnableCanvas)
                        Return
                    End If
                Wend
            End If
        End If
        Local elapsedTime:Long = Self.loopTimeHelper.getElapsedTNT()
        Local wait:Long = Long(Self.loopTimeHelper.delay)
        If elapsedTime > wait Then
            elapsedTime = wait
        Else
            Self.processGameSleep(wait - elapsedTime)
        End If
    End Method
    

    Method isSingleThread:Int()
        Return False
    End Method
    

    Method run()
        Self.setCurrentThread()
    End Method
    

    Method end2()
    End Method
    

    Method getType:Int()
        Return -1
    End Method
End Type

Type RunnableCanvas_S
    Global jinst:RunnableCanvas_S

    Function jc:RunnableCanvas_S()
        If jinst = Null Then
            jinst = New RunnableCanvas_S
            jinst.jclinit()
        End If
        Return jinst
    End Function

    Method jclinit()
    End Method
End Type


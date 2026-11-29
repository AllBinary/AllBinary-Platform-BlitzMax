' Generated Code Do Not Modify
' package org.allbinary.input.automation.module
' juses RunnableInterface LogUtil CommonStrings InputAutomationActionInterface CaptureWorkerInterface ImageComparisonWorker MotionRectanglesWorker Thread Exception RuntimeException TimeDelayHelper CommonLabels

Type AbstractInputAutomationWorker Extends JObject Implements RunnableInterface
    Field logUtil_t:LogUtil
    Field commonStrings_t:CommonStrings
    Field index_AbstractInputAutomationWorker:Long
    Field running_AbstractInputAutomationWorker:Int
    Field inputAutomationActionInterface_AbstractInputAutomationWorker_t:InputAutomationActionInterface
    Field captureWorkerInterface_AbstractInputAutomationWorker_t:CaptureWorkerInterface
    Field imageComparisonWorker_AbstractInputAutomationWorker_t:ImageComparisonWorker
    Field motionRectanglesWorker_AbstractInputAutomationWorker_t:MotionRectanglesWorker
    Field captureThread_AbstractInputAutomationWorker:Thread

    ' Java field initializers and instance blocks run after the super constructor
    Method jfields_AbstractInputAutomationWorker()
        Self.logUtil_t = LogUtil_S.getInstance()
        Self.commonStrings_t = CommonStrings_S.getInstance()
    End Method
    

    Method jinit_AbstractInputAutomationWorker:AbstractInputAutomationWorker(inputAutomationActionInterface_l:InputAutomationActionInterface)
        Self.jfields_AbstractInputAutomationWorker()
        Return Self
    End Method
    

    Method setThread(thread_l:Thread)
    End Method
    

    Method isRunning:Int()
        Return Self.running_AbstractInputAutomationWorker
    End Method
    

    Method setRunning(running:Int)
        Self.running_AbstractInputAutomationWorker = running
    End Method
    

    Method isAnyDataWorkerRunning:Int()
        If (Self.captureThread_AbstractInputAutomationWorker <> Null) And (((Self.captureThread_AbstractInputAutomationWorker.isAlive() Or Self.getCaptureWorker().isRunning()) Or Self.getMotionRectanglesWorker().isRunning()) Or Self.getImageComparisonWorker().isRunning()) Then
            Return True
        End If
        Return False
    End Method
    

    Method startDataWorkers()
        If (Not Self.isAnyDataWorkerRunning()) Then
            Self.captureThread_AbstractInputAutomationWorker = New Thread.jinit_Thread(Self.getCaptureWorker())
            Self.logUtil_t.putF("Starting CaptureWorkers - Need more images - Thread State: " + Self.captureThread_AbstractInputAutomationWorker.getState().toString(), Self, "startCaptureWorkers")
            Self.captureThread_AbstractInputAutomationWorker.start()
        End If
    End Method
    

    Method waitForDataWorkers()
        #jl1
        While Self.isAnyDataWorkerRunning()
            Self.logUtil_t.putF("Waiting", Self, Self.commonStrings_t.RUN)
            Thread_S.sleep(250)
        Wend
    End Method
    

    Method stopDataWorkers()
        Self.getCaptureWorker().setRunning(False)
    End Method
    

    Method process()
        Throw New RuntimeException.jinit_RuntimeException()
    End Method
    

    Method run()
        Try
            Self.logUtil_t.putF(Self.commonStrings_t.START, Self, Self.commonStrings_t.RUN)
            Self.setRunning(True)
            Local timeHelper:TimeDelayHelper = New TimeDelayHelper.jinit_TimeDelayHelper(1000)
            #jl2
            While Self.isRunning()
                timeHelper.setStartTimeTNT()
                Self.process()
                Self.index_AbstractInputAutomationWorker :+ 1
                Self.logUtil_t.putF(((CommonLabels_S.getInstance().ELAPSED + String(timeHelper.getElapsedTNT())) + " Index: ") + String(Self.index_AbstractInputAutomationWorker), Self, Self.commonStrings_t.RUN)
            Wend
            Self.stopDataWorkers()
            Self.waitForDataWorkers()
            Self.logUtil_t.putF(Self.commonStrings_t.END_, Self, Self.commonStrings_t.RUN)
        Catch e:Exception
            Self.logUtil_t.put(Self.commonStrings_t.EXCEPTION, Self, Self.commonStrings_t.RUN, e)
        End Try
    End Method
    

    Method getInputAutomationActionInterface:InputAutomationActionInterface()
        Return Self.inputAutomationActionInterface_AbstractInputAutomationWorker_t
    End Method
    

    Method setInputAutomationActionInterface(inputAutomationActionInterface_l:InputAutomationActionInterface)
        Self.inputAutomationActionInterface_AbstractInputAutomationWorker_t = inputAutomationActionInterface_l
    End Method
    

    Method getCaptureWorker:CaptureWorkerInterface()
        Return Self.captureWorkerInterface_AbstractInputAutomationWorker_t
    End Method
    

    Method setCaptureWorker(captureWorkerInterface_l:CaptureWorkerInterface)
        Self.captureWorkerInterface_AbstractInputAutomationWorker_t = captureWorkerInterface_l
    End Method
    

    Method getImageComparisonWorker:ImageComparisonWorker()
        Return Self.imageComparisonWorker_AbstractInputAutomationWorker_t
    End Method
    

    Method setImageComparisonWorker(imageComparisonWorker_l:ImageComparisonWorker)
        Self.imageComparisonWorker_AbstractInputAutomationWorker_t = imageComparisonWorker_l
    End Method
    

    Method getMotionRectanglesWorker:MotionRectanglesWorker()
        Return Self.motionRectanglesWorker_AbstractInputAutomationWorker_t
    End Method
    

    Method setMotionRectanglesWorker(motionRectanglesWorker_l:MotionRectanglesWorker)
        Self.motionRectanglesWorker_AbstractInputAutomationWorker_t = motionRectanglesWorker_l
    End Method
End Type

Type AbstractInputAutomationWorker_S
    Global jinst:AbstractInputAutomationWorker_S

    Function jc:AbstractInputAutomationWorker_S()
        If jinst = Null Then
            jinst = New AbstractInputAutomationWorker_S
            jinst.jclinit()
        End If
        Return jinst
    End Function

    Method jclinit()
    End Method
End Type


' Generated Code Do Not Modify
' package org.allbinary.input.media.image.capture
' juses BasicEventHandler CapturedImageWorkerResultsListener LogUtil CommonStrings BasicArrayListD BasicArrayList Exception CapturedImageWorkerResultsEvent AllBinaryEventObject TimeDelayHelper BufferedImage CapturedImageInputOutput CommonLabels

Type SaveCapturedImageWorker Extends BasicEventHandler Implements CapturedImageWorkerResultsListener
    ' logUtil is the field of BasicEventHandler
    ' commonStrings is the field of BasicEventHandler
    Field running_SaveCapturedImageWorker:Int
    Field capturedImageWorkerResultsEventVector_SaveCapturedImageWorker:BasicArrayList

    ' Java field initializers and instance blocks run after the super constructor
    Method jfields_SaveCapturedImageWorker()
        Self.logUtil_t = LogUtil_S.getInstance()
        Self.commonStrings_t = CommonStrings_S.getInstance()
        Self.capturedImageWorkerResultsEventVector_SaveCapturedImageWorker = New BasicArrayListD.jinit_BasicArrayListD()
    End Method
    

    Method jinit_SaveCapturedImageWorker:SaveCapturedImageWorker()
        Self.jinit_BasicEventHandler()
        Self.jfields_SaveCapturedImageWorker()
        Return Self
    End Method
    

    Method isRunning:Int()
        Return Self.running_SaveCapturedImageWorker
    End Method
    

    Method setRunning(running:Int)
        Self.running_SaveCapturedImageWorker = running
    End Method
    

    Method onCaptureEvent(capturedImageEvent:CapturedImageWorkerResultsEvent)
        Self.capturedImageWorkerResultsEventVector_SaveCapturedImageWorker.add(capturedImageEvent)
        Self.run()
    End Method
    

    Method onEvent(allBinaryEventObject_l:AllBinaryEventObject)
        Self.onCaptureEvent(CapturedImageWorkerResultsEvent(allBinaryEventObject_l))
    End Method
    

    Method run()
        Try
            Self.logUtil_t.putF(Self.commonStrings_t.START, Self, Self.commonStrings_t.RUN)
            Self.setRunning(True)
            Local timeHelper:TimeDelayHelper = New TimeDelayHelper.jinit_TimeDelayHelper(1000)
            timeHelper.setStartTimeTNT()
            Local capturedImageWorkerResultsEvent_l:CapturedImageWorkerResultsEvent = (CapturedImageWorkerResultsEvent(Self.capturedImageWorkerResultsEventVector_SaveCapturedImageWorker.get(0)))
            Local screenBufferedImage:BufferedImage = capturedImageWorkerResultsEvent_l.getBufferedImage()
            New CapturedImageInputOutput.jinit_CapturedImageInputOutput().save(screenBufferedImage, capturedImageWorkerResultsEvent_l.getFrame())
            Self.capturedImageWorkerResultsEventVector_SaveCapturedImageWorker.remove(capturedImageWorkerResultsEvent_l)
            Self.logUtil_t.putF(CommonLabels_S.getInstance().ELAPSED + String(timeHelper.getElapsedTNT()), Self, Self.commonStrings_t.RUN)
            Self.setRunning(False)
            Self.logUtil_t.putF(Self.commonStrings_t.END_, Self, Self.commonStrings_t.RUN)
        Catch e:Exception
            Self.logUtil_t.put(Self.commonStrings_t.EXCEPTION, Self, Self.commonStrings_t.RUN, e)
        End Try
    End Method
End Type

Type SaveCapturedImageWorker_S
    Global jinst:SaveCapturedImageWorker_S

    Function jc:SaveCapturedImageWorker_S()
        If jinst = Null Then
            jinst = New SaveCapturedImageWorker_S
            jinst.jclinit()
        End If
        Return jinst
    End Function

    Method jclinit()
    End Method
End Type


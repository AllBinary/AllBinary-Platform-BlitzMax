' Generated Code Do Not Modify
' package org.allbinary.input.media.image.capture
' juses BasicEventHandler CaptureWorkerInterface LogUtil CommonStrings ScreenScavangerRobot ProcessingFrameIndexFactory Exception Thread TimeDelayHelper BufferedImage JLong CapturedBufferedImagesCacheSingleton BufferedImageFrameCacheable CapturedImageWorkerResultsEvent CommonLabels

Type ScreenCaptureImagesWorker Extends BasicEventHandler Implements CaptureWorkerInterface
    ' logUtil is the field of BasicEventHandler
    ' commonStrings is the field of BasicEventHandler
    Field running_ScreenCaptureImagesWorker:Int
    Field screenScavangerRobot_ScreenCaptureImagesWorker_t:ScreenScavangerRobot

    ' Java field initializers and instance blocks run after the super constructor
    Method jfields_ScreenCaptureImagesWorker()
        Self.logUtil_t = LogUtil_S.getInstance()
        Self.commonStrings_t = CommonStrings_S.getInstance()
    End Method
    

    Method jinit_ScreenCaptureImagesWorker:ScreenCaptureImagesWorker()
        Self.jinit_BasicEventHandler()
        Self.jfields_ScreenCaptureImagesWorker()
        Self.screenScavangerRobot_ScreenCaptureImagesWorker_t = New ScreenScavangerRobot.jinit_ScreenScavangerRobot()
        ScreenCaptureImagesWorker_S.jc().index = ProcessingFrameIndexFactory_S.next_()
        Return Self
    End Method
    

    Method isRunning:Int()
        Return Self.running_ScreenCaptureImagesWorker
    End Method
    

    Method setRunning(running:Int)
        Self.running_ScreenCaptureImagesWorker = running
    End Method
    

    Method setThread(thread_l:Thread)
    End Method
    

    Method run()
        Try
            Self.logUtil_t.putF(Self.commonStrings_t.START, Self, Self.commonStrings_t.RUN)
            Self.setRunning(True)
            Local timeHelper:TimeDelayHelper = New TimeDelayHelper.jinit_TimeDelayHelper(1000)
            #jl1
            While Self.isRunning()
                timeHelper.setStartTimeTNT()
                Local bufferedImage_l:BufferedImage = Self.screenScavangerRobot_ScreenCaptureImagesWorker_t.getScreenAsBufferedImages()[0]
                Local frame:JLong = New JLong.jinit_JLong(ScreenCaptureImagesWorker_S.jc().index)
                ScreenCaptureImagesWorker_S.jc().index :+ 1
                CapturedBufferedImagesCacheSingleton_S.getInstance().add(New BufferedImageFrameCacheable.jinit_BufferedImageFrameCacheable(bufferedImage_l, frame))
                Local capturedImageEvent:CapturedImageWorkerResultsEvent = New CapturedImageWorkerResultsEvent.jinit_CapturedImageWorkerResultsEvent(Self, frame, bufferedImage_l)
                Self.fireEvent(capturedImageEvent)
                Self.logUtil_t.putF(CommonLabels_S.getInstance().ELAPSED + String(timeHelper.getElapsedTNT()), Self, Self.commonStrings_t.RUN)
                Self.setRunning(False)
            Wend
            Self.logUtil_t.putF(Self.commonStrings_t.END_, Self, Self.commonStrings_t.RUN)
        Catch e:Exception
            Self.logUtil_t.put(Self.commonStrings_t.EXCEPTION, Self, Self.commonStrings_t.RUN, e)
        End Try
    End Method
End Type

Type ScreenCaptureImagesWorker_S
    Global jinst:ScreenCaptureImagesWorker_S
    Field index:Long

    Function jc:ScreenCaptureImagesWorker_S()
        If jinst = Null Then
            jinst = New ScreenCaptureImagesWorker_S
            jinst.jclinit()
        End If
        Return jinst
    End Function

    Method jclinit()
    End Method
End Type


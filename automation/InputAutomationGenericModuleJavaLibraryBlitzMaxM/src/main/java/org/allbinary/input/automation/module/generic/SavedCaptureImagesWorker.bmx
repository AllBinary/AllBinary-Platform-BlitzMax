' Generated Code Do Not Modify
' package org.allbinary.input.automation.module.generic
' juses BasicEventHandler CaptureWorkerInterface LogUtil CommonStrings ScreenScavangerRobot SavedCaptureGenericProfileDataWorkerType ProcessingFrameIndexFactory Exception Thread TimeDelayHelper JLong StringMaker LongUtil MediaDataFactory File ImageIO BufferedImage CapturedBufferedImagesCacheSingleton BufferedImageFrameCacheable CapturedImageWorkerResultsEvent CommonLabels

Type SavedCaptureImagesWorker Extends BasicEventHandler Implements CaptureWorkerInterface
    ' logUtil is the field of BasicEventHandler
    Field commonStrings_SavedCaptureImagesWorker_t:CommonStrings
    Field running_SavedCaptureImagesWorker:Int
    Field screenScavangerRobot_SavedCaptureImagesWorker_t:ScreenScavangerRobot
    Field savedCaptureGenericProfileDataWorkerType_SavedCaptureImagesWorker_t:SavedCaptureGenericProfileDataWorkerType

    ' Java field initializers and instance blocks run after the super constructor
    Method jfields_SavedCaptureImagesWorker()
        Self.logUtil_t = LogUtil_S.getInstance()
        Self.commonStrings_SavedCaptureImagesWorker_t = CommonStrings_S.getInstance()
    End Method
    

    Method jinit_SavedCaptureImagesWorker:SavedCaptureImagesWorker(savedCaptureGenericProfileDataWorkerType_l:SavedCaptureGenericProfileDataWorkerType)
        Self.jinit_BasicEventHandler()
        Self.jfields_SavedCaptureImagesWorker()
        Self.savedCaptureGenericProfileDataWorkerType_SavedCaptureImagesWorker_t = savedCaptureGenericProfileDataWorkerType_l
        Self.screenScavangerRobot_SavedCaptureImagesWorker_t = New ScreenScavangerRobot.jinit_ScreenScavangerRobot()
        SavedCaptureImagesWorker_S.jc().index = ProcessingFrameIndexFactory_S.next_()
        Return Self
    End Method
    

    Method setThread(thread_l:Thread)
    End Method
    

    Method isRunning:Int()
        Return Self.running_SavedCaptureImagesWorker
    End Method
    

    Method setRunning(running:Int)
        Self.running_SavedCaptureImagesWorker = running
    End Method
    

    Method run()
        Try
            Self.logUtil_t.putF(Self.commonStrings_SavedCaptureImagesWorker_t.START, Self, Self.commonStrings_SavedCaptureImagesWorker_t.RUN)
            Self.setRunning(True)
            Local timeHelper:TimeDelayHelper = New TimeDelayHelper.jinit_TimeDelayHelper(1000)
            #jl1
            While Self.isRunning()
                timeHelper.setStartTimeTNT()
                Local frame:JLong = New JLong.jinit_JLong(SavedCaptureImagesWorker_S.jc().index)
                Local filePathStringBuffer:StringMaker = New StringMaker.jinit_StringMaker()
                filePathStringBuffer.append(Self.savedCaptureGenericProfileDataWorkerType_SavedCaptureImagesWorker_t.getPath())
                filePathStringBuffer.append(LongUtil_S.fillIn(frame.toString()))
                filePathStringBuffer.append(MediaDataFactory_S.getInstance().JPG.getExtension())
                Local filePath:String = filePathStringBuffer.toString()
                Self.logUtil_t.putF("Loading Image File Path: " + filePath, Self, Self.commonStrings_SavedCaptureImagesWorker_t.RUN)
                Local file_l:File = New File.jinit_File(filePath)
                If file_l.isFile() Then
                    Local bufferedImage_l:BufferedImage = ImageIO_S.read(file_l)
                    SavedCaptureImagesWorker_S.jc().index :+ 1
                    CapturedBufferedImagesCacheSingleton_S.getInstance().add(New BufferedImageFrameCacheable.jinit_BufferedImageFrameCacheable(bufferedImage_l, frame))
                    Local capturedImageEvent:CapturedImageWorkerResultsEvent = New CapturedImageWorkerResultsEvent.jinit_CapturedImageWorkerResultsEvent(Self, frame, bufferedImage_l)
                    Self.fireEvent(capturedImageEvent)
                Else
                    Self.logUtil_t.putF("Could Not Load File: " + filePath, Self, Self.commonStrings_SavedCaptureImagesWorker_t.RUN)
                End If
                Self.logUtil_t.putF(CommonLabels_S.getInstance().ELAPSED + String(timeHelper.getElapsedTNT()), Self, Self.commonStrings_SavedCaptureImagesWorker_t.RUN)
                Self.setRunning(False)
            Wend
            Self.logUtil_t.putF(Self.commonStrings_SavedCaptureImagesWorker_t.END_, Self, Self.commonStrings_SavedCaptureImagesWorker_t.RUN)
        Catch e:Exception
            Self.logUtil_t.put(Self.commonStrings_SavedCaptureImagesWorker_t.EXCEPTION, Self, Self.commonStrings_SavedCaptureImagesWorker_t.RUN, e)
        End Try
    End Method
End Type

Type SavedCaptureImagesWorker_S
    Global jinst:SavedCaptureImagesWorker_S
    Field index:Long

    Function jc:SavedCaptureImagesWorker_S()
        If jinst = Null Then
            jinst = New SavedCaptureImagesWorker_S
            jinst.jclinit()
        End If
        Return jinst
    End Function

    Method jclinit()
    End Method
End Type


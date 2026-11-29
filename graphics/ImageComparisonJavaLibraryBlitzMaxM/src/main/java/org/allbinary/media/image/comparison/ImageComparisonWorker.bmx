' Generated Code Do Not Modify
' package org.allbinary.media.image.comparison
' juses BasicEventHandler CapturedImageWorkerResultsListener LogUtil CommonStrings BasicArrayListD BasicArrayList ImageComparatorConstraintsInterface ImageComparator Exception CapturedImageWorkerResultsEvent AllBinaryEventObject TimeDelayHelper ImageComparisonResult JLong ImageComparisonResultFrameCacheable ImageComparisonResultCacheSingleton ImageComparisonResultsEvent StringMaker CommonLabels

Type ImageComparisonWorker Extends BasicEventHandler Implements CapturedImageWorkerResultsListener
    ' logUtil is the field of BasicEventHandler
    Field commonStrings_ImageComparisonWorker_t:CommonStrings
    Field bufferedImageVector_ImageComparisonWorker:BasicArrayList
    Field imageComparatorConstraintsInterface_ImageComparisonWorker_t:ImageComparatorConstraintsInterface
    Field imageComparator_ImageComparisonWorker_t:ImageComparator
    Field running_ImageComparisonWorker:Int
    Field index2_ImageComparisonWorker:Int

    ' Java field initializers and instance blocks run after the super constructor
    Method jfields_ImageComparisonWorker()
        Self.logUtil_t = LogUtil_S.getInstance()
        Self.commonStrings_ImageComparisonWorker_t = CommonStrings_S.getInstance()
        Self.bufferedImageVector_ImageComparisonWorker = New BasicArrayListD.jinit_BasicArrayListD()
    End Method
    

    Method jinit_ImageComparisonWorker:ImageComparisonWorker(imageComparatorConstraintsInterface_l:ImageComparatorConstraintsInterface)
        Self.jinit_BasicEventHandler()
        Self.jfields_ImageComparisonWorker()
        Self.imageComparatorConstraintsInterface_ImageComparisonWorker_t = imageComparatorConstraintsInterface_l
        Self.imageComparator_ImageComparisonWorker_t = New ImageComparator.jinit_ImageComparator(imageComparatorConstraintsInterface_l)
        Return Self
    End Method
    

    Method isRunning:Int()
        Return Self.running_ImageComparisonWorker
    End Method
    

    Method setRunning(running:Int)
        Self.running_ImageComparisonWorker = running
    End Method
    

    Method onCaptureEvent(capturedImageWorkerResultsEvent_l:CapturedImageWorkerResultsEvent)
        Self.bufferedImageVector_ImageComparisonWorker.add(capturedImageWorkerResultsEvent_l)
        If Self.bufferedImageVector_ImageComparisonWorker.size() > 1 Then
            Self.run()
        End If
    End Method
    

    Method onEvent(allBinaryEventObject_l:AllBinaryEventObject)
        Self.onCaptureEvent(CapturedImageWorkerResultsEvent(allBinaryEventObject_l))
    End Method
    

    Method run()
        Try
            Self.logUtil_t.putF(Self.commonStrings_ImageComparisonWorker_t.START, Self, Self.commonStrings_ImageComparisonWorker_t.RUN)
            Self.setRunning(True)
            Local timeHelper:TimeDelayHelper = New TimeDelayHelper.jinit_TimeDelayHelper(1000)
            timeHelper.setStartTimeTNT()
            If Self.imageComparatorConstraintsInterface_ImageComparisonWorker_t.isFrameAllowed(Self.index2_ImageComparisonWorker) Then
                Local capturedImageWorkerResultsEvent_l:CapturedImageWorkerResultsEvent[] = New CapturedImageWorkerResultsEvent[2]
                capturedImageWorkerResultsEvent_l[0] = CapturedImageWorkerResultsEvent(Self.bufferedImageVector_ImageComparisonWorker.get(0))
                capturedImageWorkerResultsEvent_l[1] = CapturedImageWorkerResultsEvent(Self.bufferedImageVector_ImageComparisonWorker.get(1))
                If Self.imageComparatorConstraintsInterface_ImageComparisonWorker_t.isImageValid(capturedImageWorkerResultsEvent_l[0].getBufferedImage()) And Self.imageComparatorConstraintsInterface_ImageComparisonWorker_t.isImageValid(capturedImageWorkerResultsEvent_l[1].getBufferedImage()) Then
                    Local imageComparisonResult_l:ImageComparisonResult = Self.imageComparator_ImageComparisonWorker_t.compare(capturedImageWorkerResultsEvent_l[0].getBufferedImage(), capturedImageWorkerResultsEvent_l[1].getBufferedImage(), capturedImageWorkerResultsEvent_l[0].getFrame(), capturedImageWorkerResultsEvent_l[1].getFrame(), 0)
                    Local frame:JLong = capturedImageWorkerResultsEvent_l[1].getFrame()
                    Local imageComparisonResultFrameCacheable_l:ImageComparisonResultFrameCacheable = New ImageComparisonResultFrameCacheable.jinit_ImageComparisonResultFrameCacheable(imageComparisonResult_l, frame)
                    ImageComparisonResultCacheSingleton_S.getInstance().add(imageComparisonResultFrameCacheable_l)
                    Self.fireEvent(New ImageComparisonResultsEvent.jinit_ImageComparisonResultsEvent(Self, imageComparisonResult_l))
                    Self.logUtil_t.putF(New StringMaker.jinit_StringMaker().append("Image Comparison Result: ").append(imageComparisonResult_l.toString()).append(" for frame: ").appendlong(frame).toString(), Self, Self.commonStrings_ImageComparisonWorker_t.RUN)
                Else
                    Self.logUtil_t.putF("An Image Was Not Valid: Image Worker Event Processing terminated", Self, Self.commonStrings_ImageComparisonWorker_t.RUN)
                End If
            End If
            Self.bufferedImageVector_ImageComparisonWorker.remove(0)
            Self.index2_ImageComparisonWorker :+ 1
            Local message:String = New StringMaker.jinit_StringMaker().append("Frame: ").appendint(Self.index2_ImageComparisonWorker).append(CommonLabels_S.getInstance().ELAPSED).appendlong(timeHelper.getElapsedTNT()).toString()
            Self.logUtil_t.putF(message, Self, Self.commonStrings_ImageComparisonWorker_t.RUN)
            Self.setRunning(False)
            Self.logUtil_t.putF(Self.commonStrings_ImageComparisonWorker_t.END_, Self, Self.commonStrings_ImageComparisonWorker_t.RUN)
        Catch e:Exception
            Self.logUtil_t.put(Self.commonStrings_ImageComparisonWorker_t.EXCEPTION, Self, Self.commonStrings_ImageComparisonWorker_t.RUN, e)
        End Try
    End Method
End Type

Type ImageComparisonWorker_S
    Global jinst:ImageComparisonWorker_S

    Function jc:ImageComparisonWorker_S()
        If jinst = Null Then
            jinst = New ImageComparisonWorker_S
            jinst.jclinit()
        End If
        Return jinst
    End Function

    Method jclinit()
    End Method
End Type

